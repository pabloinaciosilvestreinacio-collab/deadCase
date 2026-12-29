extends Node

signal inventory_changed(items: Array)
signal journal_changed(documents: Array)
signal objective_changed(text: String)
signal message_requested(text: String)
signal document_opened(title: String, content: String)
signal dialogue_opened(actor_id: String, title: String, body: String, choices: Array)
signal dialogue_choice_made(actor_id: String, choice_id: String)
signal dialogue_closed
signal mission_finished(result: String)
signal generator_changed(is_running: bool)
signal trust_changed(actor_id: String, value: int)

const INVENTORY_CAPACITY: int = 8

var pending_checkpoint := {}
var collected_drawers := {}
var inventory: Array[Dictionary] = []
var documents: Array[Dictionary] = []
var visited_sectors: Dictionary = {}
var discovered_doors: Dictionary = {}
var objective_text: String = "Entre na recepção e fale com o funcionário."
var has_weapon: bool = false
var generator_restored: bool = false
var generator_fuse_installed: bool = false
var employee_spoken: bool = false
var cabin_file_found: bool = false
var survivor_decided: bool = false
var survivor_rescued: bool = false
var survivor_abandoned: bool = false
var mission_complete: bool = false
var modal_open: bool = false
var current_dialogue_actor: String = ""
var npc_trust: Dictionary = {
	"reception_employee": 50,
	"injured_survivor": 50
}


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	objective_changed.emit(objective_text)


func set_objective(value: String) -> void:
	# Objectives are state, not events: repeated interactions/load restores must not
	# create duplicate HUD banners or advance a route twice.
	if objective_text == value:
		return
	objective_text = value
	objective_changed.emit(objective_text)


func refresh_objective() -> void:
	# Derive the next actionable objective from persistent flags. This is safe to
	# call after documents, NPC decisions, reloads, or equipment arrive out of order.
	if mission_complete:
		return
	if generator_restored and rescue_called:
		set_objective("Vá até a clareira de extração e sinalize a equipe de resgate.")
	elif generator_restored:
		set_objective("Use o rádio energizado para solicitar o resgate.")
	elif generator_fuse_installed:
		set_objective("Reative o gerador no anexo técnico e depois use o rádio.")
	elif has_item("fuse"):
		set_objective("Leve o fusível ao anexo técnico e restaure o gerador.")
	elif survivor_decided:
		set_objective("Encontre o fusível no depósito e restaure o gerador.")
	elif has_weapon:
		set_objective("Reúna suprimentos médicos e o fusível no depósito; depois vá à enfermaria.")
	elif cabin_file_found:
		set_objective("Vasculhe o depósito para encontrar o fusível; depois verifique a enfermaria.")
	elif employee_spoken:
		set_objective("Investigue a Cabana 07 e encontre o prontuário D-02.")


func notify(value: String) -> void:
	message_requested.emit(value)


func add_item(item_id: String, item_name: String, item_kind: String, quantity: int = 1) -> bool:
	if quantity <= 0:
		return false
	if item_kind == "ammo":
		for index in range(inventory.size()):
			if String(inventory[index].get("id", "")) == item_id:
				var entry: Dictionary = inventory[index]
				entry["quantity"] = int(entry.get("quantity", 0)) + quantity
				inventory[index] = entry
				inventory_changed.emit(inventory)
				notify("Coletado: %s x%d" % [item_name, quantity])
				return true
	if inventory.size() >= INVENTORY_CAPACITY:
		notify("Inventário cheio. Libere um espaço antes de coletar.")
		return false
	inventory.append({"id": item_id, "name": item_name, "kind": item_kind, "quantity": quantity})
	if item_id == "pistol":
		has_weapon = true
		refresh_objective()
	elif item_id == "fuse":
		notify("Fusível obtido. Instale-o no painel da sala do gerador depois de verificar a enfermaria.")
		refresh_objective()
	inventory_changed.emit(inventory)
	notify("Coletado: %s" % item_name)
	return true


func has_item(item_id: String) -> bool:
	return get_item_quantity(item_id) > 0


func get_item_quantity(item_id: String) -> int:
	for entry in inventory:
		if String(entry.get("id", "")) == item_id:
			return int(entry.get("quantity", 0))
	return 0


func consume_item(item_id: String, quantity: int = 1) -> bool:
	if quantity <= 0:
		return false
	for index in range(inventory.size()):
		if String(inventory[index].get("id", "")) == item_id:
			var entry: Dictionary = inventory[index]
			var current: int = int(entry.get("quantity", 0))
			if current < quantity:
				return false
			current -= quantity
			if current <= 0:
				inventory.remove_at(index)
			else:
				entry["quantity"] = current
				inventory[index] = entry
			if item_id == "pistol":
				has_weapon = false
			inventory_changed.emit(inventory)
			return true
	return false


func take_ammo(requested: int) -> int:
	var available: int = get_item_quantity("ammo_9mm")
	var amount: int = mini(requested, available)
	if amount > 0:
		consume_item("ammo_9mm", amount)
	return amount


func use_medical_item() -> int:
	if has_item("medkit"):
		consume_item("medkit", 1)
		return 50
	if has_item("bandage"):
		consume_item("bandage", 1)
		return 20
	return 0


func add_document(document_id: String, title: String, content: String) -> bool:
	for entry in documents:
		if String(entry.get("id", "")) == document_id:
			return false
	documents.append({"id": document_id, "title": title, "content": content})
	journal_changed.emit(documents)
	notify("Evidência registrada no diário: %s" % title)
	if document_id == "D-02":
		cabin_file_found = true
		refresh_objective()
	return true


func open_document(title: String, content: String) -> void:
	modal_open = true
	document_opened.emit(title, content)


func open_journal_document(document_id: String) -> void:
	if document_id == "P-04" and luggage_seen:
		open_document(TAG_TITLE,TAG_TEXT)
		return
	if document_id == "P-03" and trail_seen:
		open_document(TRACE_TITLE, TRACE_TEXT)
		return
	if document_id == "P-02" and notebook_seen:
		open_document(NOTEBOOK_TITLE,NOTEBOOK_TEXT)
		return
	if document_id == "P-01" and reservation_seen:
		open_document(RESERVATION_TITLE,RESERVATION_TEXT)
		return
	for entry in documents:
		if String(entry.get("id", "")) == document_id:
			open_document(String(entry.get("title", "Documento")), String(entry.get("content", "")))
			return


func start_dialogue(actor_id: String, title: String, body: String, choices: Array) -> void:
	current_dialogue_actor = actor_id
	modal_open = true
	dialogue_opened.emit(actor_id, title, body, choices)


# Cruzamento opcional do diário. Cada conclusão dura até a próxima partida.
const Dossier = preload("res://scripts/dossie.gd")
var conclusions := {}
var reservation_seen := false
var luggage_seen := false
const TAG_TITLE := "P-04 • Etiqueta da bagagem"
const TAG_TEXT := "Cabana 07 • Uma mala com a inscrição FIELD TRIP. Não há nome legível. A etiqueta indica o tipo de viagem, sem identificar o passageiro."

var trail_seen := false
var route_step := 0
const NORTH_ROUTE := ["sign","tracks","clearing"]

func trace_route(mark: String) -> bool:
	if not trail_seen or not conclusions.has("F") or route_step>=NORTH_ROUTE.size():
		return false
	if mark!=NORTH_ROUTE[route_step]:
		return false
	route_step+=1
	return true

const TRACE_TITLE := "P-03 • Marcas no barro"
const TRACE_TEXT := "Na curva da trilha norte, sulcos de sola seguem para noroeste. Perco o rastro onde o chão endurece. Não consigo datar as marcas nem identificar quem passou.\n\nConferir os horários da central antes de associar o rastro a qualquer ruído."
var notebook_seen := false
const NOTEBOOK_TITLE := "P-02 • Caderno de excursão"
const NOTEBOOK_TEXT := "Pinewood • Excursão escolar\n\nA etiqueta de identificação está em branco. Na capa, a inscrição FIELD TRIP.\n\nA presença de material escolar na Cabana 07 é compatível com a reserva. Não permite identificar o dono do caderno."
const RESERVATION_TITLE := "P-01 • Escaninho de reservas"
const RESERVATION_TEXT := "A etiqueta associa a excursão à ala das cabanas. Confira o tamanho do grupo e a acomodação especial no registro de hóspedes do balcão."


func inspect_reservation() -> void:
	reservation_seen = true
	if not documents.any(func(doc): return doc.id == "D-01"):
		open_document(RESERVATION_TITLE,RESERVATION_TEXT)
		return
	start_dialogue("reservation", "P-01 • Reservas de 17 de outubro",
		"Qual etiqueta combina o tamanho da excursão com a acomodação especial do D-01?", [
			{"id":"small","label":"07 participantes • Cabana 14"},
			{"id":"tour","label":"14 participantes • Cabana 07"},
			{"id":"other","label":"14 participantes • Cabana 03"},
			{"id":"cancel","label":"Rever registro"}])


func review_case(key: String) -> void:
	if current_dialogue_actor != "" or conclusions.has(key) or key not in ["C", "D", "F", "G"]:
		return
	if Dossier.sources(key, documents).size() != Dossier.CASES[key][1].size():
		return
	if key == "F":
		start_dialogue("case_F", "Trilha norte • D-04 e D-06",
			"O que o registro das 01h06 permite concluir?", [
			{"id":"visitor", "label":"Quem retirou a chave voltou pela trilha"},
			{"id":"noise", "label":"Houve ruído, mas a origem é desconhecida"},
			{"id":"cancel", "label":"Voltar"}])
	elif key == "G":
		start_dialogue("case_G", "Excursão • D-01, D-02 e D-05",
			"Como registrar a menção a Sam?", [
			{"id":"unknown", "label":"Não há vínculo confirmado com um código clínico"},
			{"id":"identity", "label":"A lista confirma que Sam era V-07"},
			{"id":"cancel", "label":"Voltar"}])
	elif key == "C":
		start_dialogue("case_C", "Fichas clínicas • D-02 e D-03",
			"Qual observação aparece para o mesmo código nos dois registros?", [
			{"id":"fever", "label":"V-07 apresentou febre"},
			{"id":"motor", "label":"V-03 apresentou alteração motora"},
			{"id":"cancel", "label":"Voltar"}])
	else:
		start_dialogue("case_D", "Depoimento • D-03, D-05 e D-06",
			"Qual parte do relato tem apoio em um registro independente?", [
			{"id":"consent", "label":"Todos consentiram com o protocolo"},
			{"id":"hospital", "label":"Havia restrição de envio ao hospital"},
			{"id":"cancel", "label":"Voltar"}])


var access_verified := false
var radio_verified := false


var radio_step := 0
var rescue_called := false


func use_radio() -> void:
	if not generator_restored:
		notify("Rádio sem energia. Restaure o gerador.")
		return
	if not rescue_called:
		rescue_called = true
		refresh_objective()
		notify("Pedido de resgate transmitido.")
	if Dossier.sources("E", documents).size() < 2:
		notify("Pedido transmitido. Compare o controle de chaves com o registro de comunicações.")
		return
	if radio_step == 4:
		notify("Pedido transmitido. A autoria do bloqueio permanece desconhecida.")
		return
	_radio_question()


func _radio_question() -> void:
	var choices := []
	for index in [[1,0,2],[3,2,1],[2,4,3],[4,3]][radio_step]:
		choices.append({"id":str(index), "label":Dossier.EVENTS[index+2][2]})
	choices.append({"id":"cancel", "label":"Voltar aos registros"})
	var time: String = Dossier.EVENTS[radio_step+2][1]
	start_dialogue("radio_log", "Rádio • Reconstrução da madrugada",
		"Pedido de resgate transmitido. Qual evento corresponde a %s? Consulte D-04 e D-06." % time, choices)


func _radio_answer(choice: String) -> void:
	close_dialogue()
	if choice == "cancel":
		return
	if choice != str(radio_step):
		notify("Confira a fonte e o horário. O pedido de desligamento e o de bloqueio são distintos.")
		return
	radio_step += 1
	if radio_step < 4:
		_radio_question()
	else:
		radio_verified = true
		conclusions["E"] = Dossier.sources("E", documents)
		open_document("Rádio • Sequência reconstruída", Dossier.timeline(documents) + "\n\nA última chamada foi da enfermaria. A autoria do bloqueio não foi demonstrada.")


func review_records() -> void:
	var ids := {}
	for entry in documents:
		ids[entry["id"]] = true
	if current_dialogue_actor != "" or not ids.has("D-01") or not ids.has("D-04"):
		return
	if not access_verified:
		start_dialogue("review_access", "D-01 / D-04 • Controle de hóspedes",
			"Qual anotação corresponde à acomodação dos voluntários identificados por número?", [
			{"id": "trail", "label": "17/10 • 21h40 — retirada da chave"},
			{"id": "cabin", "label": "17/10 • 22h15 — acesso sem registro"},
			{"id": "cancel", "label": "Rever documentos"}])
	elif ids.has("D-06") and not radio_verified:
		start_dialogue("review_radio", "D-04 / D-06 • Comunicações",
			"Quanto tempo passou entre a chamada não identificada e o pedido de bloqueio anotado no controle de chaves?", [
			{"id": "14", "label": "14 minutos"},
			{"id": "4", "label": "4 minutos"},
			{"id": "cancel", "label": "Rever documentos"}])


func choose_dialogue(choice_id: String) -> void:
	if current_dialogue_actor == "reservation":
		close_dialogue()
		if choice_id == "tour":
			conclusions["A"] = ["D-01","P-01"]
			notify("Reserva localizada. Abra a gaveta para retirar a chave.")
		elif choice_id != "cancel":
			notify("Compare o número de participantes com o número da cabana.")
		return
	if current_dialogue_actor == "radio_log":
		_radio_answer(choice_id)
		return
	if current_dialogue_actor in ["case_C","case_D","case_F","case_G"]:
		var key := current_dialogue_actor.right(1)
		close_dialogue()
		if choice_id == "cancel":
			return
		if choice_id == {"C":"fever","D":"hospital","F":"noise","G":"unknown"}[key]:
			conclusions[key] = Dossier.sources(key, documents)
			notify(Dossier.CASES[key][2])
		else:
			notify({"C":"Confira o código em cada ficha.", "D":"Ouvir que houve acordo não comprova consentimento.",
				"F":"O registro de ruído identifica alguém?", "G":"Verifique se a lista contém nomes."}[key])
		return
	if current_dialogue_actor in ["review_access", "review_radio"]:
		var first := current_dialogue_actor == "review_access"
		close_dialogue()
		if choice_id == "cancel":
			return
		if first and choice_id == "cabin":
			access_verified = true
			conclusions["B"] = Dossier.sources("B", documents)
			notify("Cabana 07 • Acesso sem registro às 22h15.")
		elif not first and choice_id == "4":
			radio_verified = true
			conclusions["E"] = Dossier.sources("E", documents)
			notify("Chamada às 00h28. Pedido de bloqueio às 00h32.")
		else:
			notify("Confira a acomodação no D-01." if first else "Distinga a chamada do pedido da administração.")
		return
	if current_dialogue_actor == "generator_panel":
		current_dialogue_actor = ""
		dialogue_closed.emit()
		modal_open = false
		if choice_id == "aux_main":
			generator_restored = true
			generator_changed.emit(true)
			refresh_objective()
			notify("Gerador restaurado. Rádio de emergência energizado.")
		elif choice_id != "cancel":
			notify("O disjuntor principal desarmou. Confira a ordem no painel.")
		return
	if current_dialogue_actor != "":
		dialogue_choice_made.emit(current_dialogue_actor, choice_id)
	current_dialogue_actor = ""
	dialogue_closed.emit()
	modal_open = false


func close_dialogue() -> void:
	current_dialogue_actor = ""
	dialogue_closed.emit()
	modal_open = false


func add_trust(actor_id: String, delta: int) -> void:
	var current: int = int(npc_trust.get(actor_id, 50))
	current = clampi(current + delta, 0, 100)
	npc_trust[actor_id] = current
	trust_changed.emit(actor_id, current)


func get_trust(actor_id: String) -> int:
	return int(npc_trust.get(actor_id, 50))


func resolve_survivor(helped: bool) -> void:
	if survivor_decided:
		return
	survivor_decided = true
	survivor_rescued = helped
	survivor_abandoned = not helped
	if helped:
		add_trust("injured_survivor", 40)
		refresh_objective()
		notify("Sobrevivente estabilizado (+Confiança). Ele será levado na extração.")
	else:
		add_trust("injured_survivor", -50)
		refresh_objective()
		notify("Você deixou o sobrevivente para trás (-Confiança).")


func activate_generator() -> bool:
	if generator_restored:
		notify("O gerador já está funcionando.")
		return true
	if not generator_fuse_installed:
		if not has_item("fuse"):
			notify("Falta um fusível industrial. Procure na sala de armazenamento.")
			return false
		consume_item("fuse", 1)
		generator_fuse_installed = true
		refresh_objective()
	start_dialogue("generator_panel", "PAINEL DO GERADOR",
		"Fusível instalado. A placa indica que o circuito auxiliar deve estabilizar antes do principal.",
		[
			{"id": "aux_main", "label": "Rearmar auxiliar e depois principal"},
			{"id": "main_aux", "label": "Rearmar principal e depois auxiliar"},
			{"id": "cancel", "label": "Voltar"}
		])
	return false

func finish_mission() -> void:
	if not generator_restored:
		notify("A extração ainda não pode ser solicitada. Restaure o gerador.")
		return
	if not rescue_called:
		notify("Use o rádio energizado antes de sinalizar a extração.")
		return
	if mission_complete:
		return
	# A clareira mantém a solicitação de extração da missão original.
	mission_complete = true
	modal_open = true
	var result := "Extração concluída."
	if survivor_rescued:
		result += " O sobrevivente foi resgatado."
	elif survivor_abandoned:
		result += " O sobrevivente foi deixado para trás."
	if documents.size() >= 6:
		result += " Todas as evidências principais foram reunidas."
	else:
		result += " Algumas evidências ficaram para trás."
	mission_finished.emit(result)


func reset_for_new_run() -> void:
	pending_checkpoint = {}
	collected_drawers.clear()
	notebook_seen = false
	trail_seen = false
	luggage_seen = false
	route_step = 0
	reservation_seen = false
	radio_step = 0
	rescue_called = false
	conclusions.clear()
	access_verified = false
	radio_verified = false
	inventory.clear()
	documents.clear()
	visited_sectors.clear()
	discovered_doors.clear()
	objective_text = "Entre na recepção e fale com o funcionário."
	has_weapon = false
	generator_restored = false
	generator_changed.emit(false)
	generator_fuse_installed = false
	employee_spoken = false
	cabin_file_found = false
	survivor_decided = false
	survivor_rescued = false
	survivor_abandoned = false
	mission_complete = false
	modal_open = false
	current_dialogue_actor = ""
	npc_trust = {
		"reception_employee": 50,
		"injured_survivor": 50
	}
	inventory_changed.emit(inventory)
	journal_changed.emit(documents)
	objective_changed.emit(objective_text)
