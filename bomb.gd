extends Area2D



func _physics_process(delta: float) -> void:
	var position : Vector2 = get_global_mouse_position()
	
func kaboom():
	var crosshair = preload("res://1.png")
	Input.set_custom_mouse_cursor(crosshair)
	
	
