extends Control


var rewardPrice: int = 50
var pathToload: String


func _ready() -> void:
	$race/reward.text = "Reward: " +str(rewardPrice) + " BitCash"

func on_accept_pressed() -> void:
	Loader.LoadScene(pathToload)

func on_close_pressed(event: InputEvent) -> void:
	queue_free()
