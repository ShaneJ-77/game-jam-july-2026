extends CharacterBody2D

@onready var _animated_sprite = $AnimatedSprite2D

# engine calls every time it needs to calc a physics update
func _physics_process(delta: float) -> void:
	# calc desired movement direction of players
	var direction = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	velocity = direction * 600
	if direction.x < 0:
		_animated_sprite.play("idle_left")
	else:
		_animated_sprite.play("idle_right")
		
	if Input.is_action_just_pressed("push"):
		pass
	move_and_slide()
