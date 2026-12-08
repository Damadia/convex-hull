extends Button

@onready var cx_hull : Control
@onready var father : TabContainer
 
var tween_anim_sce = preload("res://scenes/basics_animations.tscn")

func _ready() -> void:
	pressed.connect(on_press)
	set_process_input(false)

func on_press() -> void:
	var tw : Node = tween_anim_sce.instantiate()
	var tw2 : Node = tween_anim_sce.instantiate()
	add_child(tw)
	add_child(tw2)
	if tw.has_method("move"):
		tw.move(father, Vector2(-4000,father.position.y))
		tw2.move($"../../../../UI_info/Button", Vector2(-4000, $"../../../../UI_info/Button".position.y))
	set_process_input(true)
	if tw.has_method("opacity"):
		print("Reach over here 2")
		tw.opacity($"../../../../UI_info/Label")	
	tw.queue_free()
	tw2.queue_free()
	
	var set_a = cx_hull.quick_hull()
	cx_hull.close_polygon(set_a)
	
	
func _input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo:
		if event.keycode == KEY_ESCAPE:
			get_tree().reload_current_scene()


func _process(delta: float) -> void:
	pass
