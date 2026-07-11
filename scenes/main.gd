extends Node
@onready var label: Label = $UI/Panel/Label

	
var counting = 0

func scorekeep():
	var score = 50*PirateCap.killcountpc + 10*BaldiePirate.killcountbp
	return (score)

func add_points():
	var score = scorekeep()
	label.text = str(score)

func spawn_mob():
	var new_mob = preload("res://scenes/baldiepirate.tscn").instantiate()
	%PathFollow2D.progress_ratio = randf()
	new_mob.global_position = %PathFollow2D.global_position
	add_child(new_mob)
	
func spawn_cap():
	var new_mob = preload("res://scenes/piratecap.tscn").instantiate()
	%PathFollow2D.progress_ratio = randf()
	new_mob.global_position = %PathFollow2D.global_position
	add_child(new_mob)

func _on_timer_timeout() -> void:
	counting +=1
	add_points()
	if counting%8!=0:
		spawn_mob()
	else:
		spawn_cap()


func _on_archer_health_depleted() -> void:
	%GameOver.visible = true
	%Panel.position = Vector2(530,430)
	
	
	
