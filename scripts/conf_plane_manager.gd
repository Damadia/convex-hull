extends CanvasLayer

@export var amount_points : SpinBox 
@export var tab2_parent : TabBar
@export var t_container : TabContainer

@export var convex_hull : Control
@export var cards_container : Control

@export var points_colors : ColorRect
@export var edges_colors : ColorRect

@export var line_e1 : LineEdit
@export var line_e2 : LineEdit

@export var exe_btn : Button

func _ready() -> void:
	tab2_parent.amount_points_sp = amount_points
	tab2_parent.tab_parent = t_container
	amount_points.value_changed.connect(tab2_parent.on_sb_change)
	amount_points.value_changed.connect(ahhh)
	
	tab2_parent.convex_hull = convex_hull
	convex_hull.cards_container = cards_container
	
	convex_hull.col_points = points_colors
	convex_hull.col_edges = edges_colors
	
	convex_hull.le1 = line_e1
	convex_hull.le2 = line_e2
	
	exe_btn.cx_hull = convex_hull
	exe_btn.father = t_container
	
func _process(delta: float) -> void:
	pass

func ahhh():
	print("a")
	print(amount_points.value)
