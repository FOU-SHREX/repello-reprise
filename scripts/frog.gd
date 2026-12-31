extends CharacterBody2D

const GRAVITY : int = 5000
const JUMP_SPEED : int = -1500

func _physics_process(delta) -> void:
	velocity.y += GRAVITY * delta
	if is_on_floor():
		if Input.is_action_pressed("jump"):
			velocity.y = JUMP_SPEED
			$AnimatedSprite2D.play("jump")
		elif  Input.is_action_just_pressed("parry"):
			$AnimatedSprite2D.play("parry")
	else:
		$AnimatedSprite2D.play("running")
	
		
	move_and_slide()
