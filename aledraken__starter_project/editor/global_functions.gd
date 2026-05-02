extends Node

## Rotates the node to follow the direction.
func look_at_dir(target: Node, direction) -> void:
	if direction is Vector3:
		direction = Vector2(direction.x, direction.z)
	target.rotation.y = atan2(-direction.x, -direction.y)

## Rotates the node to follow the direction.
func follow_dir(target: Node, direction, delta: float) -> void:
	if direction is Vector3:
		direction = Vector2(direction.x, direction.z)
	target.rotation.y = lerp_angle(target.rotation.y, atan2(-direction.x, -direction.y), delta)

## Raycast from screen position.
func screen_cast(screen_pos: Vector2, ray_length: float,\
camera: Camera3D, player: Node3D) -> Dictionary:
	var space_state := player.get_world_3d().direct_space_state
	var origin := camera.project_ray_origin(screen_pos)
	var end := origin + camera.project_ray_normal(screen_pos) * ray_length
	var query := PhysicsRayQueryParameters3D.create(origin, end)
	var result := space_state.intersect_ray(query)
	return result
