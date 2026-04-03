extends CharacterBody2D

const SPEED = 150.0

# Lấy sẵn "Đạo diễn" AnimationPlayer để xài
@onready var anim = $AnimationPlayer 

func _physics_process(_delta):
	var direction = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	
	if direction:
		velocity = direction * SPEED
		
		# Bật hoạt ảnh dựa theo hướng đi
		if direction.x > 0:
			anim.play("walk_right")
		elif direction.x < 0:
			anim.play("walk_left")
		elif direction.y > 0:
			anim.play("walk_down")
		elif direction.y < 0:
			anim.play("walk_up")
			
	else:
		velocity = Vector2.ZERO
		# Dừng hoạt ảnh khi buông tay khỏi bàn phím
		anim.stop() 

	move_and_slide()
