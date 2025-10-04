class_name Console
extends Node2D

var ipAddress: String = "172.0.0.1"

var output: Label
var input: LineEdit


func on_input_entered(currInput: String) -> void:
	if currInput == "get_ip -self":
		var data: String = output.text
		data += ("\nIP: " + ipAddress)
		output.text = data
		input.clear()
	elif currInput == "clear":
		output.text = ""
		input.clear()
	elif currInput == "quit":
		get_tree().quit(0)

func _ready():
	output = get_node("bg/output")
	input = get_node("bg/input")

func _process(delta):
	pass
