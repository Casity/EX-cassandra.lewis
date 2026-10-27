extends CharacterBody2D


const _SPEED := 300.0
const _JUMP_VELOCITY := -500.0

var is_playing := true


func _physics_process(delta: float) -> void:
	if is_playing == true:
		if not is_on_floor():
			velocity += get_gravity() * delta
		if Input.is_action_just_pressed("jump") and is_on_floor():
			velocity.y = _JUMP_VELOCITY
		var direction := Input.get_axis("move_left", "move_right")
		if direction:
			velocity.x = direction * _SPEED
			$AnimatedSprite2D.play("walk")
		else:
			velocity.x = move_toward(velocity.x, 0, _SPEED)
			$AnimatedSprite2D.play("idle")
		if direction < 0:
				$AnimatedSprite2D.flip_h = true
		elif direction > 0:
			$AnimatedSprite2D.flip_h = false
		move_and_slide()
