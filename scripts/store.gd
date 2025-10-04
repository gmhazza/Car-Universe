extends Control


func _ready() -> void:
	if GameManager.haveCars.has("levidrive"):
		var cartab: Button = get_node("scroll/Hbox/leviDrive")
		cartab.text = "Purchased"
		cartab.disabled = true
	if GameManager.haveCars.has("cougar"):
		var cartab: Button = get_node("scroll/Hbox/cougar")
		cartab.text = "Purchased"
		cartab.disabled = true
	if GameManager.haveCars.has("beatball"):
		var cartab: Button = get_node("scroll/Hbox/beatball")
		cartab.text = "Purchased"
		cartab.disabled = true


func on_beatBall_pressed() -> void:
	var price: int = 999
	if GameManager.bitCash >= price:
		GameManager.bitCash -= price
		GameManager.haveCars.append("beatball")
		var cartab: Button = get_node("scroll/Hbox/beatball")
		cartab.text = "Purchased"
		cartab.disabled = true
		FileManager.saveTheFile("res://saves/mySave.tres")
	else:
		print("Not Enough Money")

func on_levidrive_pressed() -> void:
	var price: int = 1499
	if GameManager.bitCash >= price:
		GameManager.bitCash -= price
		GameManager.haveCars.append("levidrive")
		var cartab: Button = get_node("scroll/Hbox/leviDrive")
		cartab.text = "Purchased"
		cartab.disabled = true
		FileManager.saveTheFile("res://saves/mySave.tres")
	else:
		print("Not Enough Money")

func on_cougar_pressed() -> void:
	var price: int = 2999
	if GameManager.bitCash >= price:
		GameManager.bitCash -= price
		GameManager.haveCars.append("cougar")
		var cartab: Button = get_node("scroll/Hbox/cougar")
		cartab.text = "Purchased"
		cartab.disabled = true
		FileManager.saveTheFile("res://saves/mySave.tres")
	else:
		print("Not Enough Money")

func on_back_pressed() -> void:
	if get_parent().tempArea:
		get_parent().tempArea.show()
	queue_free()
