extends RefCounted

const CASES := {
	"A": ["Quem se hospedou?", ["D-01","P-01"], "A lista não identifica os 14 participantes."],
	"B": ["Quem abriu a área proibida?", ["D-01","D-04"], "O acesso das 22h15 não identifica quem entrou."],
	"C": ["O que fizeram na Cabana 07?", ["D-02","D-03"], "Há febre nos dois registros de V-07. A causa permanece aberta."],
	"D": ["Por que faltou ajuda?", ["D-05","D-03","D-06"], "Restrição hospitalar documentada. Consentimento não comprovado."],
	"E": ["Quem cortou contato?", ["D-04","D-06"], "O pedido de bloqueio veio quatro minutos após a chamada. Autoria desconhecida."],
	"F": ["O que houve na trilha norte?", ["D-04","D-06"], "O registro de ruído não identifica sua origem."],
	"G": ["Quem eram os alunos?", ["D-01","D-02","D-05"], "As menções a Sam não identificam V-07."]
}
const EVENTS := [
	["D-04","17/10   21h40","Retirada da chave da trilha norte"],
	["D-04","17/10   22h15","Acesso à Cabana 07 sem registro de hóspedes"],
	["D-06","18/10   00h14","Administração pede desligamento do rádio"],
	["D-06","18/10   00h28","Chamada de pessoa não identificada"],
	["D-04","18/10   00h32","Solicitação de bloqueio do rádio"],
	["D-06","18/10   01h06","Ruído contínuo na trilha norte"],
	["D-06","18/10   01h19","Ligação de emergência"]
]

static func sources(key: String, entries: Array) -> Array:
	var ids := []
	for entry in entries:
		if entry.id in CASES[key][1] and not entry.id in ids:
			ids.append(entry.id)
	return ids

static func timeline(entries: Array) -> String:
	var lines := PackedStringArray()
	for event in EVENTS:
		if entries.any(func(entry): return entry.id == event[0]):
			lines.append("%s      %s      %s" % [event[1],event[0],event[2]])
	return "\n\n".join(lines) if lines.size() else "Nenhum registro com hora exata."
