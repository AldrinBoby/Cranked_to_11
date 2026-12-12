extends Node2D
@onready var player: Node2D = $player
@onready var piston: AnimationPlayer =$"../piston/AnimationPlayer"
@onready var animated_sprite_2d: AnimatedSprite2D = $Node2D/AnimatedSprite2D
@onready var _1b: CharacterBody2D = $"../player/1b"
@onready var _1a: CharacterBody2D = $"../player/1a"

@export var area:int
var times = 0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_area_2d_body_entered(body: Node2D) -> void:
	if area == 1 and (body==player or body == _1a or body == _1b ):
		times+=1
		if times < 2:
			piston.play("up")
			animated_sprite_2d.play("on")
	if area == 2 and (body==player or body == _1a or body == _1b ):
		times+=1
		$"../in2/AnimationPlayer".play("on")
		Global.on_portal = true
		if times < 2:
			animated_sprite_2d.play("on")
