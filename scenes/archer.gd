extends CharacterBody2D
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var gun: Area2D = $gun
@onready var audio_stream_player_2d: AudioStreamPlayer2D = $AudioStreamPlayer2D
@onready var audio_stream_player_2d_2: AudioStreamPlayer2D = $AudioStreamPlayer2D2



var health = 100.0

signal health_depleted


func _physics_process(delta: float) -> void:
	var direction = Input.get_vector("left","right","up","down")
	velocity = direction * 800
	var DAMAGE_RATE = 5.0
	if Input.is_action_pressed("attack"):
		velocity = velocity*0
		animated_sprite_2d.animation = "attack"
		if gun.isReady:
			gun.shoot()
			audio_stream_player_2d.play()
	else:
		if Input.is_action_pressed("guard"):
			velocity = velocity*0
			animated_sprite_2d.animation = "default"
			%Camera2D.zoom = Vector2(0.33,0.33)
			DAMAGE_RATE = 3.0
			if Input.is_action_just_pressed("guard"):
				audio_stream_player_2d_2.play()
		else:
			if Input.is_action_just_released("guard"):
				audio_stream_player_2d_2.play()
			DAMAGE_RATE = 5.0
			%Camera2D.zoom = Vector2(0.5,0.5)
			if (velocity.x != 0 || velocity.y != 0):
				animated_sprite_2d.animation = "run"
			else:
				animated_sprite_2d.animation = "default"
		
	move_and_slide()
	
	var isLeft = Input.is_action_pressed("left")
	animated_sprite_2d.flip_h = isLeft
	
	var overlapping_obj = %damagebox.get_overlapping_bodies()
	var pirates =[]
	for body in overlapping_obj:
		if body is BaldiePirate or body is PirateCap:
			pirates.append(body)
		else:
			pass
		health -= DAMAGE_RATE*pirates.size()*delta
		%ProgressBar.value = health
		if health <=0.0:
			health_depleted.emit()
