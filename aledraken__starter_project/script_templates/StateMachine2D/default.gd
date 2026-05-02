extends StateMachine2D


func _ready() -> void:
	anim_tree.animation_finished.connect(_on_anim_finished)

	for child in get_children():
		if child is State2D:
			states[child.name.to_snake_case()] = child
			child.change_state.connect(_on_change_state)
			child.state_machine = self
			child.player = player

	if initial_state:
		initial_state.enter()
		current_state = initial_state


func _input(event: InputEvent) -> void:
	if current_state:
		current_state.update_input(event)

func _process(delta: float) -> void:
	if current_state:
		current_state.update(delta)

func _physics_process(delta: float) -> void:
	if current_state:
		current_state.update_physics(delta)

func _on_anim_finished(anim_name: StringName) -> void:
	if current_state:
		current_state.on_anim_finished(anim_name)


func _on_change_state(state: State2D, new_state_name: StringName) -> void:
	if state != current_state:
		return

	var new_state: State2D = states.get(new_state_name.to_snake_case())
	if not new_state:
		return

	if current_state:
		current_state.exit()
	new_state.enter()
	current_state = new_state
