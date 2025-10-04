extends VehicleBody3D

const maxSteeringRotation: float = deg_to_rad(30)
const acceleration: float = 120.0
const brakeForce: float = 4.0
const cameraSmooth: float = 20.0

var engineOn: bool = false
var dragMode: bool = false
var gear: int = 1

var Pivot: SpringArm3D
var Camera: Camera3D
var cinematic: Camera3D
var leftBtn: TouchScreenButton
var rightBtn: TouchScreenButton
var acceleratorBtn: TouchScreenButton
var brakeBtn: TouchScreenButton
var gearBox: VSlider


func moveCamera(event: InputEvent) -> void:
	if event is InputEventScreenDrag:
		Pivot.rotate_y(deg_to_rad(-event.relative.x * GameManager.sensitivity))

func changeCameraView() -> void:
	if Camera.current:
		cinematic.current = true
	else:
		Camera.current = true
									
func normalMode() -> void:
	get_node("frontleft").wheel_friction_slip = 1.0
	get_node("frontright").wheel_friction_slip = 1.0
	get_node("rearleft").wheel_friction_slip = 0.9
	get_node("rearright").wheel_friction_slip = 0.9

func driftMode() -> void:
	get_node("frontleft").wheel_friction_slip = 0.8
	get_node("frontright").wheel_friction_slip = 0.8
	get_node("rearleft").wheel_friction_slip = 0.4
	get_node("rearright").wheel_friction_slip = 0.4

func accelerate(btn: TouchScreenButton) -> int:
	if btn.is_pressed():return 1
	else:return 0

func applyBrake(btn: TouchScreenButton) -> int:
	if btn.is_pressed():return 1
	else:return 0

func moveSteering(left: TouchScreenButton, right: TouchScreenButton) -> int:
	if left.is_pressed():return 1
	elif right.is_pressed():return -1
	else:return 0

func _ready() -> void:
	Pivot = get_node("anchor/Pivot")
	Camera = get_node("anchor/Pivot/Camera3D")
	cinematic = get_node("cinematic")

func _physics_process(delta: float) -> void:
	cinematic.look_at(global_position, Vector3.UP)
	if cinematic.current:
		cinematic.global_position = lerp(cinematic.global_position, global_position + Vector3(0.0, 15.0, 0.0), 0.5 * delta)
	if !engineOn:return
	Pivot.global_position = lerp(Pivot.global_position, global_position + Vector3(0, 2, 0), cameraSmooth * delta)
	if ((linear_velocity.length() * 3.6) > 20) and GameManager.followCarRot:Pivot.rotation.y = lerp_angle(Pivot.rotation.y, rotation.y, delta * 4)
	if dragMode:
		engine_force = accelerate(acceleratorBtn) * acceleration * gear
		brake = applyBrake(brakeBtn) * brakeForce
	elif !dragMode:
		engine_force = accelerate(acceleratorBtn) * acceleration * gear
		brake = applyBrake(brakeBtn) * brakeForce
		steering = move_toward(steering, moveSteering(leftBtn, rightBtn) * maxSteeringRotation, 2.5 * delta)
	
