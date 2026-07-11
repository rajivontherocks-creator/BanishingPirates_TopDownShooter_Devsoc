class_name BaldiePirate
extends CharacterBody2D

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D

@onready var warrior = get_node("/root/Node/Archer")

@onready var audio_stream_player_2d: AudioStreamPlayer2D = $AudioStreamPlayer2D

static var killcountbp = 0

var isalive = true

var ispresent = false

var hasexit = false

var health = 2

func _physics_process(_delta: float) -> void:
	if not isalive:
		return
	var direction = global_position.direction_to(warrior.global_position)
	velocity = direction * 300
	if animated_sprite_2d.animation != "attack":	
		if animated_sprite_2d.animation == "hit" and animated_sprite_2d.is_playing():
			velocity = -direction * 200
		else:
			velocity = direction * 300
			if (velocity.x != 0||velocity.y != 0) and isalive:
				animated_sprite_2d.animation = "run"
			else:
				animated_sprite_2d.animation = "default"
	move_and_slide()

func take_damage():
	if not isalive:
		queue_free()
		return	
	health -=1
	if health >= 1:
		animated_sprite_2d.play("hit")
		await animated_sprite_2d.animation_finished
		animated_sprite_2d.play("run")
	elif health == 0:
		isalive = false
		collision_shape_2d.set_deferred("disabled",true)
		velocity = Vector2.ZERO
		killcountbp +=1
		animated_sprite_2d.play("killhit")
		audio_stream_player_2d.play()
		await animated_sprite_2d.animation_finished
		queue_free()
	

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name == "Archer":
		ispresent = true
		if ispresent:
			animated_sprite_2d.play("attack")
			await animated_sprite_2d.animation_finished
			animated_sprite_2d.play("run")
		else:
			animated_sprite_2d.play("run")
		
