extends Area3D

func get_interaction_prompt() -> String:
	return "E — Consultar mapa do resort"


func interact(_player: Node = null) -> void:
	var ui := get_tree().get_first_node_in_group("game_ui")
	if ui:
		ui.call("show_resort_map")
