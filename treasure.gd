extends Area2D

@onready var _animated_sprite = $AnimatedSprite2D
@onready var timer: Timer = $Timer
@onready var _collision = $CollisionShape2D

func _on_timer_timeout() -> void:
	#print("timeout")
	queue_free()

#func _process(_delta: float) -> void:
	#pass


func _on_body_entered(_body) -> void:
	# print("collided")
	visible = true
	_animated_sprite.play("default")
	timer.start(1)
	timer.connect("timeout", _on_timer_timeout)
	pass # Replace with function body.
