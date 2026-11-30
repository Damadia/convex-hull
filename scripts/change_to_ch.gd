extends Node

@export var btn : Button

func _ready() -> void:
	btn.pressed.connect(on_btn_pressed)


func on_btn_pressed() -> void:
	SceneTransition.start_load("res://scenes/convex_hull.tscn")
