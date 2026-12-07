extends Control

var set_S : Array[Vector2]

signal target_acquired

@onready var cards_container : Control:
	set(value):
		cards_container = value
		if value != null:
			target_acquired.emit()
@onready var col_points : ColorRect
@onready var col_edges : ColorRect
@onready var le1:LineEdit:
	set(value):
		le1 = value
		if value != null:
			target_acquired.emit()
@onready var le2:LineEdit:
	set(value):
		le2 = value
		if value != null:
			target_acquired.emit()

@export var set_points : Node 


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
	await target_acquired
	await target_acquired
		
	le1.focus_exited.connect(ch_col_point)
	le2.focus_exited.connect(ch_col_edge)

func ch_col_point():
	draw_points(col_points.color)
func ch_col_edge():
	pass

func _process(delta: float) -> void:
	pass
	
func update_points() ->void:
	if cards_container.get_child_count() >= set_S.size():
		new_points()
	else:
		remove_points()
	draw_points(col_points.color)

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
			realY = ly.text.to_float() * -1
		if i < set_S.size():
			set_S[i] = Vector2(realX, realY)*10 + offset 
		else:
			set_S.push_back((Vector2(realX, realY)*10+ offset))
		i+=1
		
func remove_points() -> void:
	var children_to_remove = set_S.size() - cards_container.get_child_count()
	for i in range(children_to_remove):
		set_S.pop_back()


func draw_points(clr : Color) -> void:
	print(set_S)
	for p in set_points.get_children():
		p.queue_free()
	
	for p in set_S:
		var dot := Polygon2D.new()
		dot.polygon = PackedVector2Array([
			Vector2(-5, -5), Vector2(5, -5),
			Vector2(5, 5),   Vector2(-5, 5)
		])
		dot.color = clr
		dot.position = p
		set_points.add_child(dot)
	print(set_points.get_children())

func quick_hull() -> Array[Vector2]:
	return []
