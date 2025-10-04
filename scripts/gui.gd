extends Control


var abilityEnabled: bool = false
var driftMode: bool = false

var car: VehicleBody3D
var stats: Panel

func _ready() -> void:
	stats = get_node("status")
	if get_parent() is VehicleBody3D:car = get_parent()
	car.leftBtn = get_node("left")
	car.rightBtn = get_node("right")
	car.acceleratorBtn = get_node("accelerator")
	car.brakeBtn = get_node("brake")
	car.gearBox = get_node("gearbox")
	car.engineOn = true
	car.dragMode = false

func _physics_process(delta):
	if Engine.get_physics_frames() % 15 == 0:
		stats.get_child(0).text = "SPEED  " + ("%.0f" % ((car.linear_velocity.length() * 3.6) / 1.61)) + " mph"
		if $gearbox.value == 1:stats.get_child(1).text = "GEAR  Driving"
		elif $gearbox.value == 0:stats.get_child(1).text = "GEAR  Neutral"
		else:stats.get_child(1).text = "GEAR  Reverse"
		if driftMode:stats.get_child(2).text = "MODE  Drifty"
		else:stats.get_child(2).text = "MODE  Normal"

func on_pause_pressed() -> void:
	if !get_node("pauseMenu"):
		add_child(preload("res://data/interface/pause_menu.tscn").instantiate())

func on_drift_pressed() -> void:
	if driftMode:
		car.normalMode()
		driftMode = false
	else:
		car.driftMode()
		driftMode = true


func on_ability_pressed() -> void:
	if abilityEnabled:
		abilityEnabled = false
		Engine.time_scale = 1
		$effect.hide()
	else:
		abilityEnabled = true
		Engine.time_scale = 0.5
		$effect.show()

func on_gear_changed(value: int) -> void:
	if car:car.gear = value

func on_slider_slide(event: InputEvent) -> void:
	if car:car.moveCamera(event)
