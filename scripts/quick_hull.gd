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
@export var set_lines : Control

func _ready() -> void:
	await target_acquired
	cards_container.child_order_changed.connect(update_points)
	new_points()
	refresh_connections()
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

func refresh_connections():
	for c in cards_container.get_children():
		c as Control
		var lx : LineEdit = c.get_node("bg_card/X/SpinBox")
		var ly : LineEdit = c.get_node("bg_card/Y/SpinBox")
		lx.focus_exited.connect(update_points)
		ly.focus_exited.connect(update_points)
func update_points() ->void:
	refresh_connections()		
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

func _input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo:
		if event.keycode == KEY_UP:
			var a = quick_hull()
			close_polygon(a)

func close_polygon(edges : Array[Vector2] = set_S) -> void:
	var pb : Vector2
	var pa : Vector2
	for i in range(1, edges.size()):
		pb = edges[i-1]
		pa = edges[i]
		var line := Line2D.new()
		line.width = 3.0
		line.default_color = col_edges.color
		line.joint_mode = Line2D.LINE_JOINT_SHARP
		line.top_level = true
		line.global_position = Vector2.ZERO
		line.points = PackedVector2Array([pb, pa])
		set_lines.add_child(line)
	var line := Line2D.new()
	line.width = 3.0
	line.default_color = col_edges.color
	line.joint_mode = Line2D.LINE_JOINT_SHARP
	line.top_level = true
	line.global_position = Vector2.ZERO
	line.points = PackedVector2Array([edges[edges.size()-1], edges[0]])
	set_lines.add_child(line)


func quick_hull() -> Array[Vector2]:
	var n := set_S.size()
	if n < 3:
		return set_S.duplicate()

	var pts := set_S.duplicate()
	pts.sort_custom(func(a: Vector2, b: Vector2) -> bool:
		if a.x != b.x:
			return a.x < b.x
		return a.y < b.y
	)

	var cross := func(o: Vector2, a: Vector2, b: Vector2) -> float:
		return (a.x - o.x) * (b.y - o.y) - (a.y - o.y) * (b.x - o.x)

	var hull: Array[Vector2] = []

	for p in pts:
		while hull.size() >= 2 and cross.call(hull[hull.size() - 2], hull[hull.size() - 1], p) <= 0.0:
			hull.pop_back()
		hull.append(p)

	var lower_size := hull.size() + 1
	for i in range(n - 2, -1, -1):
		var p = pts[i]
		while hull.size() >= lower_size and cross.call(hull[hull.size() - 2], hull[hull.size() - 1], p) <= 0.0:
			hull.pop_back()
		hull.append(p)

	hull.pop_back()
	return hull
