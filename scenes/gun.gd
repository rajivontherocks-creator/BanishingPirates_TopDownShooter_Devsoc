extends Area2D

var isReady = false

func _physics_process(delta: float) -> void:
	var direction: Vector2 = get_global_mouse_position()
	look_at(direction)

func shoot():
	const BULLET = preload("res://scenes/bullet.tscn")
	var new_bullet = BULLET.instantiate()
	new_bullet.global_position = %SpawnPoint.global_position
	new_bullet.global_rotation = %SpawnPoint.global_rotation
	%SpawnPoint.add_child(new_bullet)
	isReady = false

func _on_timer_timeout() -> void:
	isReady = true
