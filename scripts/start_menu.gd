extends Node


var startLabel: Label
var loadingLabel: Label
var btnBox: HBoxContainer
var animationPlayer: AnimationPlayer


func _ready() -> void:
	startLabel = get_node("UI/start")
	loadingLabel = get_node("UI/loading")
	btnBox = get_node("UI/boxBtn")
	animationPlayer = get_node("AnimationPlayer")
	
	var saveFile: String = "res://saves/mySave.tres"
	if ResourceLoader.exists(saveFile):
		FileManager.loadTheFile(saveFile)

func loadingResources() -> void:
	startLabel.hide()
	btnBox.hide()
	loadingLabel.show()

func on_optionButton_pressed() -> void:
	add_child(preload("res://data/interface/settings.tscn").instantiate())

func on_quitButton_pressed() -> void:
	get_tree().quit(0)

func on_screen_touched(event: InputEvent) -> void:
	animationPlayer.play("loadto")

func loadTo() -> void:
	get_tree().change_scene_to_file("res://data/interface/main_menu.tscn")

func deleteNode() -> void:
	queue_free()
