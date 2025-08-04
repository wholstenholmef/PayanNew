class_name MainLevel
extends Node2D

@export var starting_hour := 5
@export var starting_food := 25

@onready var day_cycle_animation_player : AnimationPlayer = %dayCycleAnimationPlayer
@onready var enemy_target_array : Array = get_tree().get_nodes_in_group("PlayerTarget")
@onready var statue_node : DemonStatue = get_tree().get_first_node_in_group("Statue")

func _ready() -> void:
	day_cycle_animation_player.seek(starting_hour)
	Global.current_food_points = starting_food

func get_statue() -> DemonStatue:
	return statue_node

func get_enemy_array() -> Array:
	return enemy_target_array
