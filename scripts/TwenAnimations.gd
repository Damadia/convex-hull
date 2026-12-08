extends Node

var tw : Tween

func _ready() -> void:
	tw = get_tree().create_tween().set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)

func move(n : Control, p : Vector2, jm: bool = false):
	tw.tween_property(n, "position", p, 1.4)
	if !jm:
		await tw.finished	

func opacity(n: Control):
	tw.tween_property(n, "modulate:a",1,2.5)
	await tw.finished	


func _process(delta: float) -> void:
	pass
