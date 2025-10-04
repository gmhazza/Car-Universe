extends Panel


@export var toyoko_tex: Texture2D
@export var cougar_tex: Texture2D
@export var leviDrive_tex: Texture2D
@export var beatball_tex: Texture2D

var haveCar: Array[String]


func _ready() -> void:
	haveCar = GameManager.haveCars
	for i in haveCar:
		var carTabs: Button = preload("res://data/interface/car_1.tscn").instantiate()
		if i == "toyoko":
			carTabs.name = "toyoko"
			carTabs.text = "Toyoko"
			carTabs.icon = toyoko_tex
			carTabs.pressed.connect(on_toyokoCar_pressed)
		elif i == "cougar":
			carTabs.name = "cougar"
			carTabs.text = "Cougar"
			carTabs.icon = cougar_tex
			carTabs.pressed.connect(on_cougarCar_pressed)
		elif i == "levidrive":
			carTabs.name = "leviDrive"
			carTabs.text = "Levi Drive"
			carTabs.icon = leviDrive_tex
			carTabs.pressed.connect(on_leviDriveCar_pressed)
		elif i == "beatball":
			carTabs.name = "beatball"
			carTabs.text = "BeatBall"
			carTabs.icon = beatball_tex
			carTabs.pressed.connect(on_beatballCar_pressed)
		get_child(1).add_child(carTabs)

func _physics_process(delta):
	pass

func on_beatballCar_pressed() -> void:
	GameManager.carToSpawn = "beatball"
	get_parent().vehicle = preload("res://data/actors/beatball_model.tscn")
	get_parent().addCar()
	queue_free()

func on_toyokoCar_pressed() -> void:
	GameManager.carToSpawn = "toyoko"
	get_parent().vehicle = preload("res://data/actors/toyoko_model.tscn")
	get_parent().addCar()
	queue_free()

func on_leviDriveCar_pressed() -> void:
	GameManager.carToSpawn = "levidrive"
	get_parent().vehicle = preload("res://data/actors/LeviDrive_model.tscn")
	get_parent().addCar()
	queue_free()

func on_cougarCar_pressed() -> void:
	GameManager.carToSpawn = "cougar"
	get_parent().vehicle = preload("res://data/actors/cougar_41_model.tscn")
	get_parent().addCar()
	queue_free()
