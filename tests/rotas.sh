#!/usr/bin/env bash
# Executar na raiz. Uso GODOT=/caminho/godot bash tests/rotas.sh
set -euo pipefail
mkdir -p /tmp/deadcase-qa
out=$(mktemp -d /tmp/deadcase-qa/rotas.XXXXXXXX)
export XDG_DATA_HOME="$out/user"
echo "Logs em $out"
run() {
    local label="$1" script="$2"
    shift 2
    local log="$out/$label.txt"
    timeout 90 "${GODOT:-godot}" --headless --fixed-fps 30 --script "tests/$script.gd" -- "$@" >"$log" 2>&1
    if grep -E 'ERROR:|SCRIPT ERROR|FALHA|Parse Error|ObjectDB instances were leaked' "$log"; then
        exit 1
    fi
    if [[ "$script" == percurso ]]; then
        grep -E '^Documentos 6 resgate (true|false) extração true' "$log"
    fi
    echo "OK $label"
}
run chave percurso
run chave-cedo percurso cedo
run servico percurso alternativo
run servico-cedo percurso alternativo cedo
run gravar checkpoint gravar
run continuar checkpoint
run energia energia
run radio radio
run integracao integracao_cabana
run interiores interiores
run gavetas gavetas
run armario armario
run registros registros
run dossie dossie

run elenco elenco_ual
run paciente pose_paciente
run trilha trilha
run menu menu
run piloto patrulha_jogavel "$out" qa piloto elenco
run base patrulha_jogavel "$out" qa base
run esquiva contato "$out" elenco
run plantao plantao
run hud hud

run lago-p0 p0_fis
run setores-p0 p0_setores
run estado-p0 p0_est
run camera-p0 p0_camera
run marcha-p1 acao_padrao
run busca-p4 ia_padrao
