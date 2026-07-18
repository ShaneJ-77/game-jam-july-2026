extends CharacterBody2D

@onready var _animated_sprite = $AnimatedSprite2D

const PUSH_FORCE = 100
const MAX_PUSH_VELOCITY = 150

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
		
	for i in get_slide_collision_count():
		var collision = get_slide_collision(i)
		var collision_item = collision.get_collider()
		if collision_item.is_in_group("Items") and abs(collision_item.get_linear_velocity().x) < MAX_PUSH_VELOCITY:
			collision_item.apply_central_impulse(collision.get_normal * -PUSH_FORCE)
	move_and_slide()
