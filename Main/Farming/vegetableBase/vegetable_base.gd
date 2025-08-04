class_name vegetableBase
extends Area2D

signal inactive

@onready var collision_shape : CollisionShape2D = %CollisionShape2D
@onready var vegetable_sprite : Sprite2D        = %vegetableSprite
@onready var shadow_sprite : Sprite2D           = %shadowSprite
@onready var pickupSFX : AudioStreamPlayer2D    = %pickupSFX

var random_movement_motion : Vector2
var mouse_hover_tweener : Tween

enum MACHINE {
	SPAWNING,
	IDLE,
	COLLECTED,
	INACTIVE
}
@onready var state := MACHINE.INACTIVE

func _ready() -> void:
	hide()

func spawn() -> void:
	state = MACHINE.SPAWNING
	show()
	random_movement_motion = Vector2(randf_range(-4, 4), randf_range(-2, 2))
	
	scale = Vector2.ONE
	vegetable_sprite.scale = Vector2.ZERO
	shadow_sprite.scale = Vector2.ZERO
	vegetable_sprite.frame = randi_range(0, 5)
	var spawn_tweener : Tween = create_tween().set_trans(Tween.TRANS_QUAD)
	spawn_tweener.tween_property(vegetable_sprite, "position:y", -32, 0.25).set_ease(Tween.EASE_OUT)
	spawn_tweener.parallel().tween_property(vegetable_sprite, "scale", Vector2.ONE, 0.25).set_ease(Tween.EASE_OUT)
	spawn_tweener.parallel().tween_property(shadow_sprite, "scale", Vector2.ONE, 0.25).set_ease(Tween.EASE_OUT)
	spawn_tweener.tween_property(vegetable_sprite, "position:y", 0, 0.25).set_ease(Tween.EASE_IN)
	await spawn_tweener.finished
	collision_shape.set_deferred("disabled", false)
	state = MACHINE.IDLE

func _physics_process(delta: float) -> void:
	if state == MACHINE.INACTIVE:
		return
	global_position.y = clamp(global_position.y, 196, 432)
	shadow_sprite.position.y = 0
	match state:
		MACHINE.SPAWNING:
			self.position += random_movement_motion 

func _on_mouse_shape_entered(shape_idx: int) -> void:
	Cursor.set_cursor_animation("open")
	if mouse_hover_tweener:
		mouse_hover_tweener.kill()
	mouse_hover_tweener = create_tween().set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_QUAD)
	mouse_hover_tweener.tween_property(vegetable_sprite, "scale", Vector2(1.25, 1.25), 0.1)

func _on_mouse_shape_exited(shape_idx: int) -> void:
	Cursor.set_cursor_animation()
	if mouse_hover_tweener:
		mouse_hover_tweener.kill()
	mouse_hover_tweener = create_tween().set_ease(Tween.EASE_IN).set_trans(Tween.TRANS_QUAD)
	mouse_hover_tweener.tween_property(vegetable_sprite, "scale", Vector2.ONE, 0.1)

func _on_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if state != MACHINE.IDLE:
		return
	if event is InputEventMouseButton:
		var mouse_event : InputEventMouseButton = event
		if mouse_event.is_pressed() and mouse_event.button_index == MOUSE_BUTTON_LEFT:
			collect()

func collect() -> void:
	var closest_pot := get_closest_pot()
	if closest_pot == null:
		return
	state = MACHINE.COLLECTED
	var closest_pot_marker_position := closest_pot.get_marker_position()
	
	pickupSFX.pitch_scale = randf_range(0.75, 1.25)
	pickupSFX.play()
	
	collision_shape.set_deferred("disabled", true)
	var collected_tweener : Tween = create_tween().set_parallel()
	collected_tweener.tween_property(self, "global_position", closest_pot_marker_position, 0.8)
	var jump_tweener : Tween = create_tween().set_trans(Tween.TRANS_QUAD)
	jump_tweener.tween_property(vegetable_sprite, "position:y", randi_range(-128, -200), 0.5).set_ease(Tween.EASE_OUT)
	jump_tweener.tween_property(vegetable_sprite, "position:y", 0, 0.5).set_ease(Tween.EASE_IN)
	jump_tweener.parallel().tween_property(self, "scale", Vector2.ZERO, 0.5)
	await collected_tweener.finished
	closest_pot.on_collected()
	set_inactive()

func set_inactive() -> void:
	state = MACHINE.INACTIVE
	inactive.emit(self)
	hide()

func get_closest_pot() -> CookingPot:
	var pots_array : Array = get_tree().get_nodes_in_group("CookingPot")
	if pots_array.is_empty():
		return null
	var closest_pot : CookingPot
	var closest_pot_distance : float = 0.0
	for pot : CookingPot in pots_array:
		var current_pot_distance : float = self.position.distance_to(pot.position)
		if current_pot_distance >= closest_pot_distance:
			closest_pot = pot
	return closest_pot
