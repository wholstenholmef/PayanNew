extends misakState

var target_vegetable : vegetableBase

func enter(previous_state : State = null) -> void:
	check_for_vegetable()
	
func check_for_vegetable() -> void:
	if (misak as MisakCooker).pick_vegetable_array_queue.is_empty():
		finished.emit(state_machine.COOKING)
	target_vegetable = (misak as MisakCooker).pick_vegetable_array_queue[0]
	misak.target_motion = misak.global_position.direction_to(target_vegetable.global_position)

func _on_separation_area_area_entered(area: Area2D) -> void:
	if area is vegetableBase:
		if area == target_vegetable:
			(area as vegetableBase).collect()
			(misak as MisakCooker).pick_vegetable_array_queue.erase(area)
			check_for_vegetable()
