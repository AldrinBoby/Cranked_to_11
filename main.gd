extends CharacterBody2D
var A = preload("res://scenes/1a.tscn").instantiate()
var B = preload("res://scenes/1b.tscn").instantiate()
const SPEED = 300.0
const JUMP_VELOCITY = -400.0


@onready var apir: Marker2D = $apir


func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("ui_left", "ui_right")
	if Input.is_action_just_pressed("l"):
		$AnimatedSprite2D.play("split")
		await $AnimatedSprite2D.animation_finished
		$".".hide()
		get_parent().add_child(A)
		get_parent().add_child(B)
		A.global_position = apir.global_position
		B.global_position = apir.global_position
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
