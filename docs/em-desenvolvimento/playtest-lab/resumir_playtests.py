#!/usr/bin/env python3
"""Resumo local, apenas para JSON do DEAD CASE Playtest Lab 03.
Uso: python resumir_playtests.py sessoes/*.json [--saida resumo.json]
Não contém nem fabrica dados de jogadores. Biblioteca padrão.
"""
import argparse, collections, json, pathlib, statistics, sys
def number(x):
    return isinstance(x,(int,float)) and not isinstance(x,bool) and x>=0
def median(values):
    vals=[v for v in values if number(v)]
    return round(statistics.median(vals),2) if vals else None
def times(sessions):
    vals=[s['clock']['active_ms']/60000 for s in sessions if number(s['clock'].get('active_ms'))]
    return {'n':len(vals),'mediana_min':median(vals),'min_min':round(min(vals),2) if vals else None,'max_min':round(max(vals),2) if vals else None}
def validate(s,p):
    if s.get('schema')!='deadcase-playtest-v1' or not isinstance(s.get('events'),list) or not isinstance(s.get('session'),dict) or not isinstance(s.get('clock'),dict): raise ValueError(f'{p}: esquema inválido')
    if s['session'].get('mode') not in ('cego','guiado','benchmark'): raise ValueError(f'{p}: modalidade inválida')
    if not s['session'].get('code') or not s['session'].get('sha'): raise ValueError(f'{p}: código/SHA ausente')
    return s
def hint_count(s, direct=False):
    prefix=('H3 —','H4 —') if direct else ('H1 —','H2 —','H3 —','H4 —')
    return sum(str(e.get('kind','')).startswith(prefix) for e in s['events'])
def summary(group):
    blind=[s for s in group if s['session']['mode']=='cego' and s['session'].get('consent') is True]
    complete=[s for s in blind if s.get('outcome')=='completo' and s['clock'].get('finishedAt')]
    no_direct=[s for s in complete if not hint_count(s,True)]
    no_help=[s for s in complete if not hint_count(s)]
    closed=[s for s in blind if s['clock'].get('finishedAt')]
    human=[s for s in group if s['session']['mode'] in ('cego','guiado') and s['session'].get('consent') is True]
    ratings={}
    for k in ('diversao','curiosidade','tensao','clareza','puzzles','justica','atmosfera','controles'):
        v=[s.get('ratings',{}).get(k) for s in blind];v=[x for x in v if number(x) and 1<=x<=5]
        ratings[k]={'n':len(v),'mediana':median(v),'notas_1_2':sum(x<=2 for x in v)}
    cases={}
    for c in 'ABCDEFG':
        entries=[(s,[e for e in s['events'] if e.get('case_id')==c]) for s in blind]
        # Events indicate observation, not proof all opportunities were available.
        cases[c]={'sessoes_com_evento':sum(bool(e) for _,e in entries),'conclusao_independente_registrada':sum(any(x.get('kind')=='Conclusão independente' for x in e) for _,e in entries),'conclusao_assistida_registrada':sum(any(x.get('kind')=='Conclusão assistida' for x in e) for _,e in entries)}
    bugs=collections.Counter(e.get('severity') or 'NE' for s in group for e in s['events'] if e.get('kind')=='Bug')
    bench=collections.defaultdict(list)
    for s in group:
        if s['session']['mode']!='benchmark' or not s.get('metricSource','').strip():continue
        ss=s['session'];key=' | '.join(ss.get(x) or 'NE' for x in ('hardware','resolution','preset'))
        bench[key].append(s)
    perf={}
    for k,arr in bench.items():
        perf[k]={'n_sessoes':len(arr),'medianas_das_amostras':{q:{'n':sum(number(s.get('metrics',{}).get(q)) for s in arr),'valor':median([s.get('metrics',{}).get(q) for s in arr])} for q in ('fps_mean','frame_p50_ms','frame_p95_ms','memory_mb','draw_calls')}}
    return {'n_total':len(group),'modalidades':dict(collections.Counter(s['session']['mode'] for s in group)),'cego':{'n_com_consentimento':len(blind),'n_encerradas':len(closed),'desfechos_encerradas':dict(collections.Counter(s.get('outcome') or 'NE' for s in closed)),'n_completo':len(complete),'n_completo_sem_solucao_direta':len(no_direct),'n_completo_sem_ajuda':len(no_help),'n_com_h1_h2_h3_h4':sum(bool(hint_count(s)) for s in blind),'duracao_todas_as_encerradas':times(closed),'duracao_completas':times(complete),'duracao_completas_sem_solucao_direta':times(no_direct),'duracao_completas_sem_ajuda':times(no_help),'friccao_min_mediana':median([s.get('summary',{}).get('friction_ms',0)/60000 for s in closed if number(s.get('summary',{}).get('friction_ms'))]),'ratings':ratings,'casos_eventos_registrados':cases},'mortes_humanas':sum(sum(e.get('kind')=='Morte' for e in s['events']) for s in human),'bugs_por_severidade_eventos':dict(bugs),'benchmark_por_configuracao':perf,'aviso':'Amostra exploratória; não é certificação. Casos contam eventos, não oportunidades comprovadas. Mediana dos p95 de amostras não é p95 de todos os quadros. Sessões incompletas não entram no cálculo de duração completa; desistências permanecem registradas. Compare builds separadamente.'}
def main():
    ap=argparse.ArgumentParser();ap.add_argument('arquivos',nargs='+',type=pathlib.Path);ap.add_argument('--saida',type=pathlib.Path);args=ap.parse_args()
    builds=collections.defaultdict(list);seen=set()
    try:
        for p in args.arquivos:
            s=validate(json.loads(p.read_text(encoding='utf-8-sig')),p);k=(s['session']['sha'],s['session']['code'],s['clock'].get('startedAt'))
            if k in seen:raise ValueError(f'{p}: sessão duplicada; preserve apenas a exportação final')
            seen.add(k);builds[s['session']['sha']].append(s)
    except (ValueError,OSError) as e:sys.exit(str(e))
    report={'schema':'deadcase-playtest-summary-v1','builds':{k:summary(arr) for k,arr in builds.items()}}
    out=json.dumps(report,ensure_ascii=False,indent=2)+'\n'
    if args.saida:args.saida.write_text(out,encoding='utf-8')
    else:print(out,end='')
if __name__=='__main__':main()
