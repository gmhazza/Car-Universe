extends Control

var textLabel: Label


func changeText() -> void:
	textLabel.text = "Car Universe"

func _ready() -> void:
	textLabel = get_node("text")

func _on_animation_player_animation_finished(anim_name):
	if anim_name == "start":
		get_tree().change_scene_to_file("res://data/interface/start_menu.tscn")
