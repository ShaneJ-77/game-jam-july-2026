class_name Item
extends CharacterBody2D

func apply_impact(impact_velocity: Vector2) -> void:
	velocity = impact_velocity

func _physics_process(_delta: float) -> void:
	move_and_slide()
