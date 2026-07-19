extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var item_scenes := [
		preload("res://item.tscn"),
		preload("res://item.tscn"),
		preload("res://item.tscn"),
		preload("res://item.tscn"),
		preload("res://item.tscn"),
		preload("res://item.tscn"),	
		preload("res://item.tscn"),
		preload("res://item.tscn"),
		preload("res://item.tscn"),
		preload("res://item.tscn"),
		preload("res://item.tscn"),
		preload("res://item.tscn"),	
	]
	
	var treasure_scene := preload("res://treasure_train_car.tscn")
	
	var viewport_size := get_viewport_rect().size
	for item in item_scenes:
		var item_scene: PackedScene = item
		var random_position := Vector2(0.0, 0.0)
		random_position.x = randf_range(0.0, viewport_size.x)
		random_position.y = randf_range(0.0, viewport_size.y)
		var item_instance = item_scene.instantiate()
		item_instance.position = random_position
		#var random_texture = textures.pick_random()	
		add_child(item_instance)
		var treasure_instance = treasure_scene.instantiate()
		treasure_instance.position = item_instance.position
		add_child(treasure_instance)
		#if item_instance:
		#var sprite = get_tree().get_node(item_instance/sprite)
			#sprite.texture = random_texture

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
