extends CharacterBody2D
var CurrentSpeed = 100

var friction = 12
@onready var AlexFrames = $AlexAnims





func _physics_process(delta):
	# i got a felling, uuuuuuuuuh, that tonight is gonna be a good night.
	var direction = Input.get_vector("ui_left", "ui_right","ui_up", "ui_down")
	if direction:
		velocity.x = direction.x * CurrentSpeed
		velocity.y = direction.y * CurrentSpeed
	else:
		velocity.x = move_toward(velocity.x, 0, CurrentSpeed * friction * delta)
		velocity.y = move_toward(velocity.y, 0, CurrentSpeed * friction * delta)
		
	if direction.x > 0:
		print("Cu")
	elif direction.x < 0:
		print("-Cu")
		
		
	if velocity.y < 0:
		AlexFrames.play("Cima")

	move_and_slide()
