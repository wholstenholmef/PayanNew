class_name mainCamera
extends Camera2D

var drag_motion := Vector2.ZERO

func _physics_process(delta: float) -> void:
	position.x += (drag_motion.x * 2.5) * delta
	position.x = clamp(position.x, 576, 1728)
