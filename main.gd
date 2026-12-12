extends CharacterBody2D
@onready var b: CharacterBody2D = $"../1b"
@onready var a: CharacterBody2D = $"../1a"
@onready var blob: AnimatedSprite2D = $AnimatedSprite2D
@onready var animated_button: AnimatedSprite2D = $"../../cranker/AnimatedSprite2D"


const SPEED = 300.0
const JUMP_VELOCITY = -270.0
var split = false
var button_state = 0
@onready var slin: CharacterBody2D = $"."
@onready var apir: Marker2D = $apir
@onready var bmark: Marker2D = $bmark

	
	
func _physics_process(delta: float) -> void:
	# Add the gravity.
	print(position)
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("a", "d")
	if Input.is_action_just_pressed("e") and !split :
		animated_button.play("on")
		split=true
		
		$AnimatedSprite2D.play("split")
		await $AnimatedSprite2D.animation_finished
		slin.hide()
		$CollisionShape2D.set_deferred("disabled",true)
		a.global_position = apir.global_position
		b.global_position = apir.global_position

	if a.global_position.distance_to(b.global_position) <= 60 and Input.is_action_just_pressed("e") and split:
		
		animated_button.play_backwards("on")
		split= false
		slin.show()
		global_position = a.global_position
		$CollisionShape2D.set_deferred("disabled",false)
		a.global_position = Vector2(10000,1000)
		b.global_position = Vector2(13000,1000)
		$AnimatedSprite2D.play_backwards("split")
		await $AnimatedSprite2D.animation_finished


	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	if velocity.x > 0 and !split and blob.animation_changed:
		blob.play("walk")
	elif velocity.x < 0 and !split and blob.animation_changed:
		blob.play("walk")
		blob.flip_h=true
	elif blob.animation != "split":
		blob.play("idle")
		
	if direction == 1:
		$AnimatedSprite2D.flip_h = false
	elif direction == -1:
		$AnimatedSprite2D.flip_h = true

	move_and_slide()
