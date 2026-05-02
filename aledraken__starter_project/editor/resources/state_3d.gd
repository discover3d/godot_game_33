@icon("res://editor/icons/State3D.svg")
extends Node
class_name State3D


@warning_ignore("unused_signal") signal change_state(State, StringName)

var state_machine: Node
var player: CharacterBody3D
var camera_yaw: Marker3D
var mesh: Node3D


## Set starting variables.
## And different stuff depending on last state (state_machine.current_state).
func enter() -> void:
	pass

## Active state changes.
func update_input(_event: InputEvent) -> void:
	pass

## Set and modify variables.
## Passive state changes.
func update(_delta: float) -> void:
	pass

## Physics.
func update_physics(_delta: float) -> void:
	pass

## Passive state changes.
func on_anim_finished(_anim_name: StringName) -> void:
	pass

## Reset variables.
func exit() -> void:
	pass
