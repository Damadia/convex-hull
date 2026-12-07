extends TabBar

var card_point = preload("res://scenes/card_point.tscn")
var current_amount_cards : int = 0
var current_group_cards : int = 0

@export var lb : Button
@export var rb : Button

@export var cards_cont : Control

signal target_assigned

var theme_cards = preload("res://themes/card_tab.tres")

@onready var amount_points_sp : SpinBox:
	set(value):
		amount_points_sp = value
		if amount_points_sp != null:
			target_assigned.emit()
@onready var tab_parent : TabContainer:
	set(value):
		tab_parent = value
		if tab_parent != null:
			target_assigned.emit()
@onready var convex_hull : Node:
	set(value):
		convex_hull = value
		if convex_hull != null:
			target_assigned.emit()	
func _ready() -> void:
	await target_assigned
	await target_assigned
	await target_assigned
	on_sb_change()
	lb.pressed.connect(to_back)
	rb.pressed.connect(to_front)
	lb.disabled = true
	
	
func to_back(check : int = 0) -> void:
	if check==0:
		place_cards(-1)
	if current_group_cards <= 0:
		lb.disabled = true
	rb.disabled = false
		
func to_front(check : int = 0) -> void:
	if check==0:
		place_cards(1)
	if current_group_cards + 2 >= current_amount_cards:
		rb.disabled = true
	lb.disabled = false

func _process(delta: float) -> void:
	pass

func on_sb_change(amount : int = 3) -> void:
	if amount_points_sp:
		amount = int(amount_points_sp.value)
	if amount > current_amount_cards:
		update_cards(amount - current_amount_cards)
	else:
		update_cards(amount - (current_amount_cards))
	to_back(1)
	to_front(1)
	place_cards()
	

func update_cards(amount : int) -> void:
	var instance_card : Control
	for i in range(amount):
		instance_card = card_point.instantiate()
		instance_card.theme = theme_cards
		#Here, the number fields to the draw button connect to the plane	
		var point_num : Label = instance_card.get_node("bg_card/point_num") 
		point_num.text = "Punto: %d" %(i+current_amount_cards+1)
		cards_cont.add_child(instance_card)
		instance_card.visible = false
	if amount < 0:
		var cards = cards_cont.get_children()
		for i in range (amount*-1):
			var c : Control = cards.pop_back()
			c.queue_free()
			
			# remove all the points
			# if there is time, make the connection with the point to remove the point in the plane
	
	current_amount_cards += amount


func place_cards(sign : int = 0) -> void:
	for c in cards_cont.get_children():
		c.visible = false
	if sign == 1:
		current_group_cards+=2
	if sign == -1:
		current_group_cards-=2
		
	var cards = cards_cont.get_children()
	var rect : Rect2 = tab_parent.get_viewport_rect()
	var y = rect.position.y/2 - rect.size.y/3
	var x 
	var i = 1
	var amount = current_amount_cards - current_group_cards 
	print("CA: %d"%current_amount_cards)
	while (i < 3 and current_group_cards + i <= current_amount_cards):
		x = 340 + (i-1)*300
		cards[current_group_cards + i - 1].position = Vector2(x,-y)
		cards[current_group_cards + i - 1].visible = true
		i+=1
		
	print(cards_cont.get_children())
	
