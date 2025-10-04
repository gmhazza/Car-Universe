class_name myCar
extends VehicleBody3D

const maxSteeringRotation: float = deg_to_rad(40)
const cameraSmooth: float = 20.0

@export var acceleration: float
@export var brakeForce: float
@export var normalFrictionF: float
@export var normalFrictionR: float
@export var driftFrictionF: float
@export var driftFrictionR: float


var engineOn: bool = false
var dragMode: bool = false
var gear: int = 1

var Pivot: SpringArm3D
var Camera: Camera3D
var leftBtn: TouchScreenButton
var rightBtn: TouchScreenButton
var acceleratorBtn: TouchScreenButton
var brakeBtn: TouchScreenButton
var gearBox: VSlider


func moveCamera(event: InputEvent) -> void:
	if not is_multiplayer_authority(): return
	
	if event is InputEventScreenDrag:
		Pivot.rotate_y(deg_to_rad(-event.relative.x * GameManager.sensitivity))
	elif event is InputEventMouseMotion:
		Pivot.rotate_y(deg_to_rad(-event.relative.x * GameManager.sensitivity))


func normalMode() -> void:
	get_node("frontleft").wheel_friction_slip = normalFrictionF
	get_node("frontright").wheel_friction_slip = normalFrictionF
	get_node("rearleft").wheel_friction_slip = normalFrictionR
	get_node("rearright").wheel_friction_slip = normalFrictionR

func driftMode() -> void:
	get_node("frontleft").wheel_friction_slip = driftFrictionF
	get_node("frontright").wheel_friction_slip = driftFrictionF
	get_node("rearleft").wheel_friction_slip = driftFrictionR
	get_node("rearright").wheel_friction_slip = driftFrictionR

func accelerate(btn: TouchScreenButton) -> int:
	if btn.is_pressed():return 1
	else:return 0

func pcDebug(key: String) -> int:
	if Input.is_action_pressed(key):
		return 1
	else:
		return 0

func applyBrake(btn: TouchScreenButton) -> int:
	if btn.is_pressed():return 1
	else:return 0

func moveSteering(left: TouchScreenButton, right: TouchScreenButton) -> int:
	if left.is_pressed():return 1
	elif right.is_pressed():return -1
	else:return 0

func _enter_tree() -> void:
	if GameManager.isMultiPlayer:
		set_multiplayer_authority(str(name).to_int())

func _ready() -> void:
	if not is_multiplayer_authority(): return
	
	Pivot = get_node("anchor/Pivot")
	Camera = get_node("anchor/Pivot/Camera3D")
	Camera.current = true

func _physics_process(delta: float) -> void:
	if not is_multiplayer_authority(): return
	
	if !engineOn:return
	Pivot.global_position = lerp(Pivot.global_position, global_position + Vector3(0, 2, 0), cameraSmooth * delta)
	if (linear_velocity.length() * 3.6) > 20:Pivot.rotation.y = lerp_angle(Pivot.rotation.y, rotation.y, delta * 4)
	if dragMode:
		engine_force = accelerate(acceleratorBtn) * acceleration * gear
		brake = applyBrake(brakeBtn) * brakeForce
	elif !dragMode:
		engine_force = accelerate(acceleratorBtn) * acceleration * gear
		#engine_force = pcDebug("acc") * acceleration * gear
		brake = applyBrake(brakeBtn) * brakeForce
		#brake = pcDebug("deacc") * brakeForce
		steering = move_toward(steering, moveSteering(leftBtn, rightBtn) * maxSteeringRotation, 2.5 * delta)
		#steering = move_toward(steering, Input.get_axis("right", "left") * maxSteeringRotation, 2.5 * delta)
	
