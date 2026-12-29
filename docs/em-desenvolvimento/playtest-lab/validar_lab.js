/* Teste funcional do script com DOM e relógio simulados, sem sessão humana.
   Não é teste browser/renderização. Execute: node validar_lab.js */
const fs=require('fs'),vm=require('vm'),assert=require('assert'),path=require('path');
const html=fs.readFileSync(path.join(__dirname,'DEAD_CASE_Playtest_Lab03.html'),'utf8');
const script=html.split('<script>')[1].split('</script>')[0];
let now=1000000000, store={}, downloads=[];
class El {
  constructor(tag,id,doc){this.tagName=tag;this._id=id;this.doc=doc;this.children=[];this.dataset={};this.events={};this.value='';this.checked=false;this.disabled=false;this.textContent=''}
  set id(v){this._id=v;this.doc.map[v]=this} get id(){return this._id}
  append(...nodes){this.children.push(...nodes);if(this.tagName==='select'&&!this.value&&nodes[0]) this.value=nodes[0].value}
  replaceChildren(...nodes){this.children=nodes} setAttribute(){} focus(){} remove(){}
  addEventListener(k,f){this.events[k]=f}
  click(){if(this.disabled)return; if(this.tagName==='a'){downloads.push(this.download);return;}this.onclick?.();this.events.click?.()}
}
function boot(){
  const doc={map:{},getElementById(id){return this.map[id]},createElement(tag){return new El(tag,'',this)},querySelectorAll(sel){if(sel==='[data-quick]')return this.map.quick.children;return []}};
  doc.body=new El('body','body',doc);
  for(const m of html.matchAll(/<(\w+)[^>]*\bid="([^"]+)"/g)){doc.map[m[2]]=new El(m[1],m[2],doc)}
  let blobs=[]; const FakeDate=class extends Date{static now(){return now}};
  const ctx={document:doc,Date:FakeDate,localStorage:{getItem:k=>store[k]??null,setItem:(k,v)=>store[k]=v,removeItem:k=>delete store[k]},location:{reload:()=>{}},confirm:()=>true,window:{addEventListener(){}},setInterval(){},setTimeout(){},URL:{createObjectURL:b=>{blobs.push(b);return 'blob:fake'},revokeObjectURL(){}},Blob:class{constructor(parts){this.parts=parts}}};
  vm.createContext(ctx);vm.runInContext(script,ctx);
  return {ctx,doc,blobs,get:id=>doc.map[id],eval:code=>vm.runInContext(code,ctx)}
}
let a=boot();
function val(id,value){const e=a.get(id);e.value=value;e.events.input?.();e.events.change?.()}
function click(id){a.get(id).click()}
click('start');assert.match(a.get('notice').textContent,/código/);
val('code','TESTE_SINTETICO_001');val('sha','TESTE-build');click('start');assert.match(a.get('notice').textContent,/consentimento/);
a.get('consent').checked=true;a.get('consent').events.change();click('start');
now+=600000;a.eval('clockOnly()');assert.equal(a.get('clock').textContent,'00:10:00');
val('sector','Recepção');val('caseId','A');a.get('quick').children[0].click();click('fricStart');now+=180000;click('fricEnd');
assert.equal(a.get('frictionCount').textContent,'03:00');
click('pause');now+=300000;a.eval('clockOnly()');assert.equal(a.get('clock').textContent,'00:13:00');click('resume');
a.get('quick').children.find(x=>x.textContent==='Dica H2').click();a.get('quick').children.find(x=>x.textContent==='Morte').click();
val('kind','Bug');click('record');assert.match(a.get('notice').textContent,/severidade/);
val('severity','P2');val('note','=teste sintético CSV');click('record');now+=3420000;
val('outcome','completo');val('rate_diversao','4');click('end');assert.match(a.get('stateLabel').textContent,/encerrada/);
click('json');click('csv');const s=JSON.parse(a.blobs[0].parts[0]);assert.equal(s.clock.active_ms,4200000);assert.equal(s.clock.wall_ms,4500000);assert.equal(s.summary.friction_ms,180000);assert.equal(s.summary.hint_count,1);assert.equal(s.summary.direct_help_count,0);assert.equal(s.summary.deaths,1);assert.match(a.blobs[1].parts[0],/'=teste sintético CSV/);
assert.equal(downloads.length,2);fs.writeFileSync(path.join(__dirname,'teste-sintetico.json'),JSON.stringify(s,null,2));fs.writeFileSync(path.join(__dirname,'teste-sintetico.csv'),a.blobs[1].parts[0]);
click('reset');assert.equal(Object.keys(store).length,0);a=boot();assert.equal(a.get('eventCount').textContent,'0');
val('code','TESTE_RECUPERACAO');val('sha','TESTE-build');a.get('consent').checked=true;a.get('consent').events.change();click('start');now+=20000;a.eval('persist()');now+=60000;a=boot();
assert.match(a.get('stateLabel').textContent,/Pausa real/);assert.equal(a.get('eventCount').textContent,'2');assert.equal(a.get('clock').textContent,'00:00:20');click('resume');now+=1000;a.eval('clockOnly()');assert.equal(a.get('clock').textContent,'00:00:21');
console.log('PASS: configuração, consentimento, relógio 70 min ativos / 75 min decorridos sintéticos, pausa, fricção, dica, morte, bug, JSON/CSV, proteção de fórmula, reset e recuperação. DOM/relógio simulados; layout de navegador não testado.');
