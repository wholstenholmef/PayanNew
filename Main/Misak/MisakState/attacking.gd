class_name misakStateAttacking
extends misakState

enum MACHINE{
	MOVING,
	ATTACKING
}
@onready var state := MACHINE.MOVING
var target : Node2D
var distance_to_target := 0.0
var attack_range := 128.0

func enter(previous_state : State = null) -> void:
	search_nearest_target()
	misak.animation_player.play((misak as MisakGuard).custom_walk_animation)

func search_nearest_target() -> void:
	var enemy_array := state_machine.level_node.get_enemy_array()
	if enemy_array.is_empty():
		target = state_machine.level_node.get_statue()
	else:
		target = calculate_nearest_enemy()

func calculate_nearest_enemy() -> Node2D:
	var enemy_array := state_machine.level_node.get_enemy_array()
	var closest_enemy : Node2D = null
	var closest_enemy_distance := INF
	for enemy : Node2D in enemy_array:
		var enemy_distance := misak.global_position.distance_squared_to(enemy.global_position)
		if enemy_distance <= closest_enemy_distance:
			closest_enemy = enemy
			closest_enemy_distance = enemy_distance
	return closest_enemy

func physics_update(delta : float) -> void:
	if not target:
		return
	match state:
		MACHINE.MOVING:
			misak.target_motion = misak.global_position.direction_to(target.global_position)
			distance_to_target = misak.global_position.distance_to(target.global_position)
			if distance_to_target <= attack_range:
				queue_attack()
		MACHINE.ATTACKING:
			pass

func queue_attack() -> void:
	state = MACHINE.ATTACKING
	misak.target_motion = Vector2.ZERO
	if misak is MisakGuard:
		var misak_guard : MisakGuard = misak
		misak_guard.animation_player.play(str(misak_guard.attack_animations.pick_random()))
		await misak_guard.animation_player.animation_finished
		state = MACHINE.MOVING

func attack() -> void:
	if not target:
		return
	if target is DemonStatue:
		(target as DemonStatue).hit(misak.stats.damage_base)
