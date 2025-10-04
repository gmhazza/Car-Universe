extends CharacterBody3D


const SPEED: float = 3.0
const JUMP_VELOCITY: float = 3.5

var sensitivity: float = 0.3
var gravity: float = 9.81

var pivot: Marker3D
var ray: RayCast3D
var interactBtn: TouchScreenButton

@onready var joystick := $UI/Joystick


func on_btn_pressed():queue_free()

func on_slider_slide(event: InputEvent) -> void:
	if event is InputEventScreenDrag:
		rotate_y(deg_to_rad(-event.relative.x * sensitivity))
		pivot.rotate_x(deg_to_rad(-event.relative.y * sensitivity))
		pivot.rotation.x = clampf(pivot.rotation.x, deg_to_rad(-80), deg_to_rad(80))

func detectItem() -> void:
	if ray.is_colliding():
		var obj := ray.get_collider()
		if obj is btn:
			interactBtn.show()

func _ready() -> void:
	pivot = get_node("Pivot")
	ray = get_node("Pivot/Camera/Ray")
	interactBtn = get_node("UI/interact")

func _physics_process(delta: float) -> void:
	detectItem()
	
	if not is_on_floor():
		velocity.y -= gravity * delta
	
	var input_dir = joystick.get_direction()
	var direction = (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)

	move_and_slide()
