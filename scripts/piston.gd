extends Node2D

#@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var main: CharacterBody2D = $"../player/main"
var times = 0 


@export var area:int

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_area_2d_body_entered(body: Node2D) -> void:
	if area == 2 and body == main:
		times += 1
		if times <= 1:
			$AnimationPlayer.play("down")
	if area == 3 and body == main:
		$AnimationPlayer.play("push")
		main.velocity.y = -800
		$AnimationPlayer.play_backwards("push")
