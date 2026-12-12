extends Control
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var main: CharacterBody2D = $"../player/main"
@onready var a: CharacterBody2D = $"../player/1a"
@onready var b: CharacterBody2D = $"../player/1b"


var press = 1

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	animated_sprite_2d.frame = 1


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
