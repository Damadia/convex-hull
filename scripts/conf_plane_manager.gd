extends CanvasLayer

@export var amount_points : SpinBox 
@export var tab2_parent : TabBar
@export var t_container : TabContainer

@export var convex_hull : Node
@export var cards_container : Control

func _ready() -> void:
	tab2_parent.amount_points_sp = amount_points
	tab2_parent.tab_parent = t_container
	amount_points.value_changed.connect(tab2_parent.on_sb_change)
	amount_points.value_changed.connect(ahhh)
	
	tab2_parent.convex_hull = convex_hull
	convex_hull.cards_container = cards_container
	
func _process(delta: float) -> void:
	pass

func ahhh():
	print("a")
	print(amount_points.value)
