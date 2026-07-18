extends Label

var score = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	text = "Treasure: " + str(score)


func _on_treasure_body_entered(body: Node2D) -> void:
	score += 10
