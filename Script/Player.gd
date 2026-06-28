extends CharacterBody2D

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D

const SPEED = 65.0
const JUMP_VELOCITY = -300.0


func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta

	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	var direction := Input.get_axis("left", "right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	if is_on_floor():
		if direction > 0:
			sprite.flip_h = false
			sprite.play("Walk")
		elif  direction < 0:
			sprite.flip_h = true
			sprite.play("Walk")
		else:
			sprite.play("Idle") 
	else:
		if direction > 0:
			sprite.flip_h = false
			sprite.play("Jump")
		elif direction < 0:
			sprite.flip_h = true
			sprite.play("Jump")
	move_and_slide()
