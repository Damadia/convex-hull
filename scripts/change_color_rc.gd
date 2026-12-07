extends LineEdit

@export var sample : ColorRect

func _ready() -> void:
	focus_exited.connect(on_change_text)


func on_change_text() -> void:
	print("Reach here -1")
	if text.length() != 6:
		print("Reach here 0!!")
		return
	var tx : String = text.to_upper()
	for c in tx:
		if not "0123456789ABCDEF".contains(c):
			return 
			
	sample.color = Color(tx)
