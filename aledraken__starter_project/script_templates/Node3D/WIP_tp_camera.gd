extends Node3D


@export var shoulder_swap_speed := 0.15
@export var shoulder_margin := 0.5
@export_group("Mouse")
## Negative to invert axis.
@export var mouse_sensitivity := Vector2(0.003, 0.003)
@export_group("Joypad")
## Negative to invert axis.
@export var joypad_sensitivity := Vector2(1.0, 1.0)
@export var joypad_balance := Vector2(0.088, 0.055)
@export var joypad_acceleration := 4.5

var pitch_max := Vector2(-1.3, 1.3)

var joypad_vector: Vector2
var velocity_vector: Vector2
var shoulder_offset: float

@onready var camera_yaw: Marker3D = $CameraYaw
@onready var camera_pitch: Marker3D = $CameraYaw/CameraPitch

@onready var x_arm: SpringArm3D = $CameraYaw/CameraPitch/XArm
@onready var z_arm: SpringArm3D = $CameraYaw/CameraPitch/XArm/ZArm
@onready var shoulder_camera: Camera3D = $CameraYaw/CameraPitch/XArm/ZArm/ShoulderCamera


func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	x_arm.spring_length = z_arm.position.x + shoulder_margin
	shoulder_offset = x_arm.spring_length

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		camera_yaw.rotation.y += -event.relative.x * mouse_sensitivity.x
		camera_pitch.rotation.x += -event.relative.y * mouse_sensitivity.y
		camera_pitch.rotation.x = clampf(camera_pitch.rotation.x, pitch_max.x, pitch_max.y)

func _process(delta: float) -> void:
	if Input.get_connected_joypads():
		var joy_direction := Input.get_vector("look_left", "look_right", "look_up", "look_down")
		joypad_vector = joypad_vector.move_toward(joy_direction, joypad_acceleration * delta)
		var sensitivity := joypad_balance * joypad_sensitivity
		camera_yaw.rotation.y += -joypad_vector.x * sensitivity.x
		camera_pitch.rotation.x += -joypad_vector.y * sensitivity.y
		camera_pitch.rotation.x = clampf(camera_pitch.rotation.x, pitch_max.x, pitch_max.y)
