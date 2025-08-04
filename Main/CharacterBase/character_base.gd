class_name CharacterBase
extends CharacterBody2D

@export var stats : statsBase
@export var separation_radius := 48.0
@export var separation_force := 25.0

var target_motion := Vector2.ZERO
var separation_motion := Vector2.ZERO
var near_objects := []

@onready var separation_area : Area2D = %separationArea
@onready var animation_player : AnimationPlayer = %AnimationPlayer
@onready var pivot_node : Node2D       = $%pivotNode

func _physics_process(delta: float) -> void:
	if not stats:
		return
	velocity = (target_motion + get_separation_force()) * stats.speed_base
	global_position.y = clamp(global_position.y, 196, 486)
	move_and_slide()

func get_separation_force() -> Vector2:
	var force := Vector2.ZERO
	near_objects = separation_area.get_overlapping_bodies()
	if near_objects.is_empty():
		return Vector2.ZERO
	for object : Node2D in near_objects:
		var dist := global_position.distance_to(object.global_position)
		if dist < separation_radius and dist > 0:
			force += (global_position - object.global_position).normalized() * (separation_force / dist)
	return force

func hit() -> void:
	pass
