extends MeshInstance3D


func on_car_passed(thatCar: Node3D) -> void:
	if thatCar is VehicleBody3D:
		get_parent().owner.makeNextCheck()
		queue_free()
