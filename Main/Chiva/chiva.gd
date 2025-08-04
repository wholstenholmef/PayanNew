class_name Chiva
extends StaticBody2D

var misak_guard_node : PackedScene = preload("res://Main/Misak/Guard/misak_guard.tscn")
var misak_cooker_node : PackedScene = preload("res://Main/Misak/Cooker/misak_cooker.tscn")

@onready var misak_node :                      = %MisakNode
@onready var misak_jump_marker : Marker2D      = %misakJumpMarker
@onready var rooftop_path : Path2D             = %rooftopPath
@onready var random_path_marker : PathFollow2D = %randomPathMarker

@onready var boarded_misaks : Array = misak_node.get_children()

func _ready() -> void:
	for misak : MisakCharacter in misak_node.get_children():
		misak.global_position = get_random_rooftop_location()
	deploy_misak("Cooker")

func deploy_misak(target_misak := "Guard") -> void:
	var target_misak_array : Array
	match target_misak:
		"Guard":
			target_misak_array = boarded_misaks.filter(func(element:Node) -> bool : return element is MisakGuard)
			spawn_misak(misak_guard_node)
			#deploy_guard()
		"Cooker":
			target_misak_array = boarded_misaks.filter(func(element:Node) -> bool : return element is MisakCooker)
			spawn_misak(misak_cooker_node)
		_:
			return 
	var random_misak : MisakCharacter = target_misak_array.pick_random()
	(random_misak as MisakCharacter).jump_from_chiva(get_random_jump_location())
	boarded_misaks.erase(random_misak)
	#spawn_misak()

#func deploy_guard() -> void:
	#var guard_array : Array = boarded_misaks.filter(func(element:Node) -> bool : return element is MisakGuard)
	#if guard_array.is_empty():
		#return
	#var random_guard : MisakGuard = guard_array.pick_random()
	#random_guard.jump_from_chiva(get_random_jump_location())
	#boarded_misaks.erase(random_guard)
	#await get_tree().create_timer(1).timeout
	#spawn_misak(misak_guard_node)

#func deploy_cooker() -> void:
	#var cooker_array : Array = boarded_misaks.filter(func(element:Node) -> bool : return element is misakco)
	#if guard_array.is_empty():
		#return
	#var random_guard : MisakGuard = guard_array.pick_random()
	#random_guard.jump_from_chiva(get_random_jump_location())
	#boarded_misaks.erase(random_guard)
	#await get_tree().create_timer(1).timeout
	#spawn_misak(misak_guard_node)

func spawn_misak(packed_scene := misak_guard_node) -> void:
	var misak_instance : MisakCharacter = packed_scene.instantiate()
	misak_node.add_child(misak_instance)
	boarded_misaks.append(misak_instance)

func get_random_rooftop_location() -> Vector2:
	random_path_marker.progress_ratio = randf_range(0, 1)
	return random_path_marker.global_position

func get_random_jump_location() -> Vector2:
	return misak_jump_marker.global_position + Vector2(randf_range(-32, 32), randf_range(-32, 32))
