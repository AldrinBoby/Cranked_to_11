extends Control
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
var press = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	animated_sprite_2d.frame = 1


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_button_pressed() -> void:
	press +=1
	if press == 1:
		animated_sprite_2d.play("on")
		Global.button_clicked.emit(1)
	if press ==2:
		animated_sprite_2d.play_backwards("on")
		Global.button_clicked.emit(2)
		press=0
