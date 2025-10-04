extends Node


const PORT: int = 9999

var enetPeer: ENetMultiplayerPeer = ENetMultiplayerPeer.new()

var ipAddress: String
var car: PackedScene
var point: Marker3D

@onready var myWorld := $multiplayerMap

func upnpSetUp() -> void:
	var upnp: UPNP = UPNP.new()
	var err: int = upnp.discover()
	
	if err == UPNP.UPNP_RESULT_SUCCESS:
		if upnp.get_gateway() and upnp.get_gateway().is_valid_gateway():
			upnp.add_port_mapping(PORT)
	elif err == UPNP.UPNP_RESULT_SOCKET_ERROR:
		print("Check Your Internet Connection")
	elif err == UPNP.UPNP_RESULT_NO_DEVICES:
		print("Your router is not UPNP enabled")

func deSpawnCar(id: int) -> void:
	point.queue_free()

func spawnCar(id: int) -> void:
	point = Marker3D.new()
	point.name = GameManager.myName
	if GameManager.carToSpawn == "cougar":
		myWorld.get_node("cougar").add_child(point)
		var myCar: VehicleBody3D = preload("res://data/actors/cougar.tscn").instantiate()
		myCar.name = str(id)
		point.add_child(myCar)
		point.get_child(0).add_child(preload("res://data/interface/car_normal_gui.tscn").instantiate())
	elif GameManager.carToSpawn == "toyoko":
		myWorld.get_node("toyoko").add_child(point)
		var myCar: VehicleBody3D = preload("res://data/actors/toyoko.tscn").instantiate()
		myCar.name = str(id)
		point.add_child(myCar)
		point.get_child(0).add_child(preload("res://data/interface/car_normal_gui.tscn").instantiate())
	elif GameManager.carToSpawn == "levidrive":
		myWorld.get_node("levidrive").add_child(point)
		var myCar: VehicleBody3D = preload("res://data/actors/levidrive.tscn").instantiate()
		myCar.name = str(id)
		point.add_child(myCar)
		point.get_child(0).add_child(preload("res://data/interface/car_normal_gui.tscn").instantiate())

	elif GameManager.carToSpawn == "beatball":
		myWorld.get_node("beatball").add_child(point)
		var myCar: VehicleBody3D = preload("res://data/actors/beatball.tscn").instantiate()
		myCar.name = str(id)
		point.add_child(myCar)
		point.get_child(0).add_child(preload("res://data/interface/car_normal_gui.tscn").instantiate())
	else:
		point.global_position.y = 1
		point.name = str(id)
		myWorld.add_child(point)
		var cam: Camera3D = Camera3D.new()
		cam.global_rotation = Vector3(0, deg_to_rad(180), 0)
		point.add_child(cam)

func on_hostNow_pressed() -> void:
	var discover: Error = enetPeer.create_server(PORT, 32)
	if discover == OK:
		multiplayer.multiplayer_peer = enetPeer
		get_node("startMenu").queue_free()
		multiplayer.peer_connected.connect(spawnCar)
		multiplayer.peer_disconnected.connect(deSpawnCar)
		spawnCar(multiplayer.get_unique_id())
		upnpSetUp()

func on_joinNow_pressed() -> void:
	ipAddress = get_node("startMenu/joinSection/ip_address").text
	if ipAddress:
		var discover: Error = enetPeer.create_client(ipAddress, PORT)
		if discover == OK:
			multiplayer.multiplayer_peer = enetPeer

func on_ip_entered(ip: String) -> void:
	ipAddress = ip

func on_back_pressed() -> void:
	GameManager.isMultiPlayer = false
	Loader.LoadScene("res://data/interface/main_menu.tscn")

func on_join_pressed() -> void:
	get_node("startMenu/btns").hide()
	get_node("startMenu/joinSection").show()

func on_host_pressed() -> void:
	get_node("startMenu/btns").hide()
	get_node("startMenu/hostSection").show()
