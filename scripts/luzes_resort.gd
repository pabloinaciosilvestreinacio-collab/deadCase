extends Node3D

# Iluminação de emergência continua disponível durante a investigação.
const CIRCUITOS := {
	"Mezanino": [0.45, 3.15], "LuzBalcao": [1.3, 2.6],
	"LuzChaves": [0.42, 1.65], "LuzPaciente": [1.3, 2.35],
	"LuzMaca": [0.32, 1.95], "LuzEscrivaninha": [1.2, 2.45],
	"LuzPainel": [0.74, 3.2], "LuzVarandaL": [0.34, 2.1],
	"LuzVarandaR": [0.34, 2.1]
}

var transition: Tween
var bulbs: StandardMaterial3D

func _ready() -> void:
	bulbs = $Luz.material_override.duplicate() as StandardMaterial3D
	$Luz.material_override = bulbs
	_set_power(GameState.generator_restored)
	GameState.generator_changed.connect(_set_power)

func _set_power(running: bool) -> void:
	if transition:
		transition.kill()
	if running:
		transition = create_tween().set_parallel()
		transition.tween_property(bulbs, "emission_energy_multiplier", 2.1, 0.45)
	else:
		bulbs.emission_energy_multiplier = 0.55
	for circuit in CIRCUITOS:
		var lamp := get_node(circuit) as OmniLight3D
		if running:
			transition.tween_property(lamp, "light_energy", CIRCUITOS[circuit][1], 0.45)
		else:
			lamp.light_energy = CIRCUITOS[circuit][0]
