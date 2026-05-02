@icon("res://editor/icons/StateMachine3D.svg")
extends Node
class_name StateMachine3D


@export var initial_state: State3D

@export var player: CharacterBody3D
@export var anim_tree: AnimationTree


var current_state: State3D
var states: Dictionary[ StringName, State3D ]
