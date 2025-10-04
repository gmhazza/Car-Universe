extends Control



func on_back_pressed() -> void:
	if get_parent().tempArea:
		get_parent().tempArea.show()
	queue_free()

func _ready() -> void:
	get_node("Box/name").text = "Name: " + GameManager.myName
	get_node("Box/cash").text = "BitCash: " + str(GameManager.bitCash)
	get_node("Box/cars").text = "Cars: " + str(GameManager.haveCars)
	get_node("Box/playtime").text = "PlayTime: " + ("%0.0f" % (GameManager.playTime / 60.0)) + " minutes"
