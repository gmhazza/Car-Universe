extends Label


var fps: int

func _physics_process(delta):
	if Engine.get_process_frames() % 60 == 0:
		fps = Engine.get_frames_per_second()
		text = ("%d" % fps) + " fps"
		if fps <= 20:
			modulate = Color.RED
		elif fps > 20 and fps <= 30:
			modulate = Color.YELLOW
		elif fps > 30 and fps <= 60:
			modulate = Color.WHITE
		elif fps > 60:
			modulate = Color.GREEN
