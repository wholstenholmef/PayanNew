class_name State
extends Node

signal finished(next_state : State)

func physics_update(delta : float) -> void:
	pass

func enter(previous_state : State = null) -> void:
	pass

func exit() -> void:
	pass
