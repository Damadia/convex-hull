extends Node

signal loading_screen_ready
@export var AP : AnimationPlayer

func _ready() -> void:
	AP.play("fade_out")
	await AP.animation_finished
	emit_signal("loading_screen_ready")

func fade_in() -> void:
	AP.play_backwards("fade_out")
	await AP.animation_finished
	emit_signal("loading_screen_ready")
	queue_free()
	
	
func on_progress_changed() -> void:
	print("Reach here 222")

func on_finished_load() -> void:
	fade_in()
	
