extends Node3D

var spawnpoint: Marker3D

func showGui() -> void:
	spawnpoint.get_child(0).get_node("GUI").show()

func hideGui() -> void:
	spawnpoint.get_child(0).get_node("GUI").hide()

func acceleration() -> void:
	set_physics_process(true)

func deaccelration() -> void:
	set_physics_process(false)

func _physics_process(delta) -> void:
	spawnpoint.get_child(0).engine_force = 200

func _ready():
	set_physics_process(false)
	spawnpoint = get_node("spawn")



