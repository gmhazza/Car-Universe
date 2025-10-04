extends Node3D


var spawnPoint: Marker3D


func on_areaRace_entered(body: Node3D) -> void:
	if body is VehicleBody3D:
		var raceMenu := preload("res://data/interface/race_menu.tscn").instantiate()
		raceMenu.rewardPrice = 100
		raceMenu.pathToload = "res://data/map/test_race.tscn"
		add_child(raceMenu)

func on_areaRace_exit(body: Node3D) -> void:
	if body is VehicleBody3D:
		if get_node("RaceMenu"):
			get_node("RaceMenu").queue_free()

func _physics_process(delta: float) -> void:
	GameManager.playTime += delta

func _ready() -> void:
	spawnPoint = get_node("spawn")
	if GameManager.carToSpawn == "cougar":
		spawnPoint.add_child(preload("res://data/actors/cougar.tscn").instantiate())
		spawnPoint.get_child(0).add_child(preload("res://data/interface/car_normal_gui.tscn").instantiate())
	elif GameManager.carToSpawn == "toyoko":
		spawnPoint.add_child(preload("res://data/actors/toyoko.tscn").instantiate())
		spawnPoint.get_child(0).add_child(preload("res://data/interface/car_normal_gui.tscn").instantiate())
	elif GameManager.carToSpawn == "levidrive":
		spawnPoint.add_child(preload("res://data/actors/levidrive.tscn").instantiate())
		spawnPoint.get_child(0).add_child(preload("res://data/interface/car_normal_gui.tscn").instantiate())
	elif GameManager.carToSpawn == "beatball":
		spawnPoint.add_child(preload("res://data/actors/beatball.tscn").instantiate())
		spawnPoint.get_child(0).add_child(preload("res://data/interface/car_normal_gui.tscn").instantiate())

	else:
		var cam: Camera3D = Camera3D.new()
		cam.global_position.y = 10
		spawnPoint.add_child(cam)
