extends Node2D
@onready var main: CharacterBody2D = $"../player/main"
@onready var _1b: CharacterBody2D = $"../player/1b"
@onready var _1a: CharacterBody2D = $"../player/1a"


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body == main or body == _1a or body ==_1b:
		$"../ColorRect2/AnimationPlayer".play("dead")
		await $"../ColorRect2/AnimationPlayer".animation_finished
		get_tree().reload_current_scene()
