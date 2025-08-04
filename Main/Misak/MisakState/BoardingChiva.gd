class_name misakStateBoardingChiva
extends misakState

func jump_from_chiva(target_position : Vector2) -> void:
	var position_tweener := create_tween()
	position_tweener.tween_property(misak, "global_position", target_position, 1)
	
	var animation_tweener := create_tween().set_trans(Tween.TRANS_QUAD)
	animation_tweener.tween_property(misak.pivot_node, "position:y", randi_range(-256,-128) , 0.5).as_relative().set_ease(Tween.EASE_OUT)
	animation_tweener.tween_property(misak.pivot_node, "position:y", 0, 0.5).set_ease(Tween.EASE_IN)
	await animation_tweener.finished
	
	if misak is MisakGuard:
		finished.emit(state_machine.ATTACKING)
	elif misak is MisakCooker:
		finished.emit(state_machine.COOKING)
