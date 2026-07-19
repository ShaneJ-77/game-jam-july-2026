class_name Item
extends CharacterBody2D

@onready var sprite: Sprite2D = $Sprite2D

func _ready() -> void:
	var textures := [
		load("res://assets/fire.png"),
		load("res://assets/mushrooms.png"),
		load("res://assets/pond.png"),
		load("res://assets/rock.png"),
		load("res://assets/skull_color.png"),
	]
	sprite.texture = textures.pick_random()
	
	sprite.scale.x = 0.5#get_viewport().size.x * 0.33
	sprite.scale.y = 0.5#get_viewport().size.y * 0.33

func apply_impact(impact_velocity: Vector2) -> void:
	velocity = impact_velocity

func _physics_process(_delta: float) -> void:
	move_and_slide()
