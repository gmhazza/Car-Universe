extends Control



func _ready() -> void:
	if GameManager.isMultiPlayer:
		var console: Console = preload("res://data/interface/console.tscn").instantiate()
		add_child(console)

func saveTheFile(path: String) -> void:
	var file: fileSaver = fileSaver.new()
	file.sensitivity = GameManager.sensitivity
	file.preset = GameManager.preset
	file.bitCash = GameManager.bitCash
	file.haveCars = GameManager.haveCars
	file.followCarRot = GameManager.followCarRot
	ResourceSaver.save(file, path)

func on_option_pressed() -> void:
	add_child(preload("res://data/interface/settings.tscn").instantiate())

func on_save_pressed() -> void:
	var saveFile: String = "res://saves/mySave.tres"
	FileManager.saveTheFile(saveFile)

func on_resume_pressed() -> void:
	queue_free()

func on_exit_pressed() -> void:
	get_tree().quit(0)
