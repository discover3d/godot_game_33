extends Camera3D


@export var target: Node3D
@export var setup: CameraData


func _ready() -> void:
	if setup.target_offset == Vector3.ZERO:
		setup.target_offset = transform.origin - target.transform.origin - setup.anchor_offset
	if setup.look_target == Vector3.ZERO:
		setup.look_target = Vector3(0, 0, 100.0)
	setup.pitch_limit.x = deg_to_rad(setup.pitch_limit.x)
	setup.pitch_limit.y = deg_to_rad(setup.pitch_limit.y)

func _process(delta: float) -> void:
	transform.origin = target.transform.origin + setup.anchor_offset

	var target_offset := setup.target_offset
	var look_target := setup.look_target
	var up_down_axis := Vector3.RIGHT.rotated(Vector3.UP, setup.rotation.y)
	target_offset = target_offset.rotated(Vector3.UP, setup.rotation.y)
	look_target = look_target.rotated(Vector3.UP, setup.rotation.y)
	target_offset = target_offset.rotated(up_down_axis, setup.rotation.x)
	look_target = look_target.rotated(up_down_axis, setup.rotation.x)

	transform.origin += target_offset
	look_at(look_target)
