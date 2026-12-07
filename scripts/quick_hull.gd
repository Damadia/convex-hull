extends Node

var set_S : Array[Vector2]

signal target_acquired

@onready var cards_container : Control:
	set(value):
		cards_container = value
		if value != null:
			target_acquired.emit()

func _ready() -> void:
	await target_acquired
	cards_container.child_order_changed.connect(update_points)
	new_points()
	for c in cards_container.get_children():
		c as Control
		var lx : LineEdit = c.get_node("bg_card/X/SpinBox")
		var ly : LineEdit = c.get_node("bg_card/Y/SpinBox")
		lx.focus_exited.connect(update_points)
		ly.focus_exited.connect(update_points)

func _process(delta: float) -> void:
	pass
	
func update_points() ->void:
	if cards_container.get_child_count() >= set_S.size():
		new_points()
	else:
		remove_points()
	print(set_S)

func new_points() -> void:
	var i = 0
	var offset : Vector2 = get_viewport().get_visible_rect().size/2
	for c in cards_container.get_children():
		var lx : LineEdit = c.get_node("bg_card/X/SpinBox")
		var ly : LineEdit = c.get_node("bg_card/Y/SpinBox")
		var realX : float = 0.0
		var realY : float = 0.0
		if !lx.text.is_empty() and lx.text.is_valid_float():
			realX = lx.text.to_float() 
		if !ly.text.is_empty() and ly.text.is_valid_float():
			realY = ly.text.to_float() 
		if i < set_S.size():
			set_S[i] = Vector2(realX, realY)*10 + offset 
		else:
			set_S.push_back((Vector2(realX, realY)*10+ offset))
		i+=1
		
func remove_points() -> void:
	var children_to_remove = set_S.size() - cards_container.get_child_count()
	for i in range(children_to_remove):
		set_S.pop_back()

func quick_hull() -> Array[Vector2]:
	return []
