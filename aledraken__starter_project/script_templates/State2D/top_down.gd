extends State2D


var speed := 5.0


func enter() -> void:
	pass

func update_input(_event: InputEvent) -> void:
	pass

func update(_delta: float) -> void:
	pass

func update_physics(_delta: float) -> void:
	var direction := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down").normalized()

	player.velocity = direction * speed

	player.move_and_slide

func on_anim_finished(_anim_name: StringName) -> void:
	pass

func exit() -> void:
	pass
