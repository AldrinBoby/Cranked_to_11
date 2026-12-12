extends Node2D
@onready var main: CharacterBody2D = $"../player/main"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body == main:
		if Global.on_portal:
			
			main.position.y=-580
			main.position.x=-100
