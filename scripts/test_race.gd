extends Node3D


var spawnPoint: Marker3D

var check: int = 0
var countDown: float = 3.50
var availableCheck: bool = true

@export var checkPoints: Array[Marker3D]


func makeNextCheck() -> void:
	if checkPoints and availableCheck:
		var inst: MeshInstance3D = preload("res://data/nodes/check_point.tscn").instantiate()
		checkPoints[check].add_child(inst)
		if check < checkPoints.size() - 1:
			check += 1
		else:
			get_node("checks/win/coll").disabled = false
			get_node("checks/win/mesh").show()
			availableCheck = false

func on_race_finished(thatCar: Node3D) -> void:
	if thatCar is VehicleBody3D:
		GameManager.bitCash += 100
		var path: String = "res://saves/mySave.tres"
		FileManager.saveTheFile(path)
		Loader.LoadScene("res://data/map/test_map.tscn")

func _physics_process(delta: float) -> void:
	GameManager.playTime += delta
	if countDown >= 0:
		countDown -= delta
		get_node("UI/countdown").text = ("%0.0f" % countDown)
	elif get_node("UI/countdown"):
		if spawnPoint.get_child(0) is VehicleBody3D:
			spawnPoint.get_child(0).freeze = false
		get_node("UI").queue_free()

func _ready():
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
		cam.global_rotation = Vector3(0, deg_to_rad(180), 0)
		cam.position.y = 3
		spawnPoint.add_child(cam)
	
	if spawnPoint.get_child(0) is VehicleBody3D:
		spawnPoint.get_child(0).freeze = true
	makeNextCheck()
