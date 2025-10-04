extends Control


@onready var LoadingScreen: PackedScene = preload("res://data/interface/loading_screen.tscn")

var SceneToLoad: String
var LoadingInstance: Node
var LoadingTime: bool = false
var isObject: bool = false


func _process(delta) -> void:
	if !LoadingTime:
		return
	var progress = []
	var status = ResourceLoader.load_threaded_get_status(SceneToLoad, progress)
	var bar = LoadingInstance.get_node("bar")
	if status == ResourceLoader.THREAD_LOAD_IN_PROGRESS:
		bar.value = progress[0] * 100
	elif status == ResourceLoader.THREAD_LOAD_LOADED:
		bar.value = 100
		if not isObject:
			get_tree().change_scene_to_packed(ResourceLoader.load_threaded_get(SceneToLoad))
		else:
			get_tree().current_scene.call_deferred("add_child", ResourceLoader.load_threaded_get(SceneToLoad))
		LoadingInstance.queue_free()
		LoadingTime = false
	elif status == ResourceLoader.THREAD_LOAD_FAILED:
		print("Failed")
		LoadingTime = false
	elif status == ResourceLoader.THREAD_LOAD_INVALID_RESOURCE:
		print("Invalid SCENE")
		LoadingTime = false
	else:
		LoadingTime = false
		print("Error Occur")

func LoadObject(object: String) -> void:
	var CurrentScene: Node = get_tree().current_scene
	LoadingInstance = LoadingScreen.instantiate()
	get_tree().root.call_deferred("add_child", LoadingInstance)
	
	if ResourceLoader.has_cached(object):
		ResourceLoader.load_threaded_get(object)
	else:
		ResourceLoader.load_threaded_request(object)
	
	LoadingTime = true
	isObject = true
	SceneToLoad = object

func LoadScene(scene: String) -> void:
	var CurrentScene: Node = get_tree().current_scene
	LoadingInstance = LoadingScreen.instantiate()
	get_tree().root.call_deferred("add_child", LoadingInstance)
	
	if ResourceLoader.has_cached(scene):
		ResourceLoader.load_threaded_get(scene)
	else:
		ResourceLoader.load_threaded_request(scene)
	
	LoadingTime = true
	isObject = false
	CurrentScene.queue_free()
	SceneToLoad = scene
