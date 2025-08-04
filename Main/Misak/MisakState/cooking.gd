class_name misakStateCooking
extends misakState

func enter(previous_state : State = null) -> void:
	var assigned_spot := search_nearest_unassigned_cooking_pot()
	if not assigned_spot:
		return
	(misak as MisakCooker).assigned_cooking_pot = assigned_spot
	assigned_spot.assigned_cooker = misak
	misak.target_motion = misak.global_position.direction_to(assigned_spot.global_position)

func search_nearest_unassigned_cooking_pot() -> CookingPot:
	var cooking_pots_array : Array = get_tree().get_nodes_in_group("CookingPot")
	if cooking_pots_array.is_empty():
		return
	var nearest_cooking_pot : CookingPot = null
	var nearest_cooking_pot_distance := INF
	for cooking_pot : CookingPot in cooking_pots_array:
		var current_distance := misak.global_position.distance_squared_to(cooking_pot.global_position)
		if current_distance <= nearest_cooking_pot_distance:
			if cooking_pot.assigned_cooker:
				continue
			nearest_cooking_pot = cooking_pot
			nearest_cooking_pot_distance = current_distance
	return nearest_cooking_pot

func physics_update(delta : float) -> void:
	var target := (misak as MisakCooker).assigned_cooking_pot
	if not target:
		return
	var distance_to_target := misak.global_position.distance_to(target.global_position)
	if distance_to_target <= 100:
		misak.target_motion = Vector2.ZERO
		match target.state:
			target.MACHINE.INACTIVE:
				target.build()
			target.MACHINE.COOKING:
				target.food_tick_timer.wait_time = target.food_tick_timer_boost_time
				if (misak as MisakCooker).pick_vegetable_array_queue.is_empty() == false:
					finished.emit(state_machine.PICKING_VEGETABLE)
