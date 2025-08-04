class_name floatingTextControl
extends Control

var floating_text : PackedScene = preload("res://Nodes/FloatingTextControl/floatingText.tscn")
@onready var size_rect := Rect2(Vector2(), size)

func push_floating_text(text := "0", target_position := Vector2.ZERO, max_position_offset := Vector2(32, 32)) -> void:
	var floating_text_instance : RichTextLabel = floating_text.instantiate()
	add_child(floating_text_instance)
	target_position -= (floating_text_instance.size / 2)
	target_position += Vector2(randf_range(-max_position_offset.x, max_position_offset.x), randf_range(-max_position_offset.y, max_position_offset.y))
	floating_text_instance.global_position = target_position
	floating_text_instance.text = text
	floating_text_instance.scale = Vector2.ZERO
	
	var text_tweener := create_tween()
	text_tweener.tween_property(floating_text_instance, "position:y", -16, 1).as_relative()
	text_tweener.parallel().tween_property(floating_text_instance, "scale", Vector2.ONE, 0.5).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_QUAD)
	text_tweener.tween_property(floating_text_instance, "scale", Vector2.ZERO, 0.1)
	await text_tweener.finished
	floating_text_instance.queue_free()

func push_jumping_text(text := "0!", target_position := Vector2.ZERO, scale_factor := 1.0, text_color := Color.WHEAT, max_position_offset := Vector2(32, 32)) -> void:
	var floating_text_instance : RichTextLabel = floating_text.instantiate()
	add_child(floating_text_instance)
	target_position -= (floating_text_instance.size / 2)
	target_position += Vector2(randf_range(-max_position_offset.x, max_position_offset.x), randf_range(-max_position_offset.y, max_position_offset.y))
	floating_text_instance.global_position = target_position
	floating_text_instance.text = text
	floating_text_instance.scale = Vector2.ZERO
	floating_text_instance.modulate = text_color
	var random_altitude := randf_range(32, 96)
	var random_x_displacement := randfn(-64, 64)
	
	var displacement_tweener := create_tween()
	displacement_tweener.parallel().tween_property(floating_text_instance, "position:x", random_x_displacement, 1.4).as_relative()
	
	var text_tweener := create_tween().set_trans(Tween.TRANS_QUAD)
	text_tweener.tween_property(floating_text_instance, "position:y", -random_altitude, 0.7).as_relative().set_ease(Tween.EASE_OUT)
	text_tweener.parallel().tween_property(floating_text_instance, "scale", Vector2.ONE * scale_factor, 0.25).set_ease(Tween.EASE_OUT)
	text_tweener.tween_property(floating_text_instance, "position:y", 16, 0.7).as_relative().set_ease(Tween.EASE_IN)
	text_tweener.tween_property(floating_text_instance, "scale", Vector2.ZERO, 0.25).set_ease(Tween.EASE_OUT)
	await text_tweener.finished
	floating_text_instance.queue_free()
