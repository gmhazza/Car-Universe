extends Node



func loadTheFile(path: String) -> void:
	var file: fileSaver = ResourceLoader.load(path)
	GameManager.sensitivity = file.sensitivity
	GameManager.playTime = file.playTime
	GameManager.myName = file.myName
	GameManager.preset = file.preset
	GameManager.bitCash = file.bitCash
	GameManager.haveCars = file.haveCars
	GameManager.followCarRot = file.followCarRot

func saveTheFile(path: String) -> void:
	var file: fileSaver = fileSaver.new()
	file.sensitivity = GameManager.sensitivity
	file.playTime = GameManager.playTime
	file.myName = GameManager.myName
	file.preset = GameManager.preset
	file.bitCash = GameManager.bitCash
	file.haveCars = GameManager.haveCars
	file.followCarRot = GameManager.followCarRot
	ResourceSaver.save(file, path)
