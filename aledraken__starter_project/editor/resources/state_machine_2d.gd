@icon("res://editor/icons/StateMachine2D.svg")
extends Node
class_name StateMachine2D


@export var initial_state: State2D

@export var player: CharacterBody2D
@export var anim_tree: AnimationTree


var current_state: State2D
var states: Dictionary[ StringName, State2D ]
