extends Node


var haveCar: Array[String]

var carSpawn: Marker3D
var instance: Node3D
var vehicle: PackedScene
var tempArea: Node3D


func on_singlePlayer_pressed() -> void:
	if GameManager.carToSpawn != " ":
		Loader.LoadScene("res://data/map/test_map.tscn")

func on_multiPlayer_pressed() -> void:
	GameManager.isMultiPlayer = true
	Loader.LoadScene("res://data/map/peer_node.tscn")

func on_credit_pressed() -> void:
	add_child(preload("res://data/interface/credit.tscn").instantiate())

func on_selectCar_pressed() -> void:
	if carSpawn.get_child(0):
		carSpawn.get_child(0).queue_free()
	var select: PackedScene = preload("res://data/interface/cars.tscn")
	var ins: Panel = select.instantiate()
	if !get_node("cars"):add_child(ins)

func on_stats_pressed() -> void:
	tempArea.hide()
	add_child(preload("res://data/interface/stats.tscn").instantiate())

func on_store_pressed() -> void:
	tempArea.hide()
	add_child(preload("res://data/interface/store.tscn").instantiate())

func _ready() -> void:
	tempArea = get_node("3D")
	carSpawn = get_node("3D/World/circle/pos")
	haveCar = GameManager.haveCars

func addCar() -> void:
	if vehicle:
		instance = vehicle.instantiate()
		carSpawn.add_child(instance)
