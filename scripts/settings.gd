class_name Settings
extends ColorRect


func customizePreset() -> void:
	GameManager.preset = "customize"

func ultraPreset() -> void:
	GameManager.preset = "ultra"
	Sun.shadow_enabled = true
	Sun.directional_shadow_mode = DirectionalLight3D.SHADOW_PARALLEL_4_SPLITS
	Sun.directional_shadow_split_1 = 0.05

func highPreset() -> void:
	GameManager.preset = "high"
	Sun.shadow_enabled = true
	Sun.directional_shadow_mode = DirectionalLight3D.SHADOW_PARALLEL_4_SPLITS
	Sun.directional_shadow_split_1 = 0.1

func mediumPreset() -> void:
	GameManager.preset = "medium"
	Sun.shadow_enabled = true
	Sun.directional_shadow_mode = DirectionalLight3D.SHADOW_PARALLEL_2_SPLITS
	Sun.directional_shadow_split_1 = 0.1

func lowPreset() -> void:
	GameManager.preset = "low"
	Sun.shadow_enabled = false
	Sun.directional_shadow_mode = DirectionalLight3D.SHADOW_ORTHOGONAL

func on_preset_changed(index: int) -> void:
	if index == 0:
		lowPreset()
	elif index == 1:
		mediumPreset()
	elif index == 2:
		highPreset()
	elif index == 3:
		ultraPreset()
	elif index == 4:
		customizePreset()

func on_back_pressed() -> void:
	queue_free()

func on_button_toggled(value: bool) -> void:
	GameManager.followCarRot = value

func on_sensitivity_changed(value: float) -> void:
	GameManager.sensitivity = value / 10

func _ready():
	$"tabs/User Settings/sensitivity/HSlider".value = GameManager.sensitivity * 10
	$"tabs/User Settings/rotation/CheckButton".toggle_mode = GameManager.followCarRot

	if GameManager.preset == "low":$"tabs/Render Settings/preset/OptionButton".selected = 0
	elif GameManager.preset == "medium":$"tabs/Render Settings/preset/OptionButton".selected = 1
	elif GameManager.preset == "high":$"tabs/Render Settings/preset/OptionButton".selected = 2
	elif GameManager.preset == "ultra":$"tabs/Render Settings/preset/OptionButton".selected = 3
	elif GameManager.preset == "customize":$"tabs/Render Settings/preset/OptionButton".selected = 4
