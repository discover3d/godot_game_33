extends State3D


var speed := 5.0


func enter() -> void:
	pass

func update_input(_event: InputEvent) -> void:
	pass

func update(_delta: float) -> void:
	pass

func update_physics(_delta: float) -> void:
	var input_dir := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	var direction := (camera_yaw.transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()

	player.velocity = direction * speed

	player.move_and_slide

func on_anim_finished(_anim_name: StringName) -> void:
	pass

func exit() -> void:
	pass
