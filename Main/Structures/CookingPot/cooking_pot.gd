class_name CookingPot
extends StaticBody2D

@export var food_per_timer_tick : int = 2
@export var food_per_veggie : int     = 5
@export var food_tick_timer_default_time := 1.5
@export var food_tick_timer_boost_time := 0.7

var current_delta_tick : float = 0.0
var collected_tweener : Tween
var assigned_cooker : MisakCooker

@onready var animation_player : AnimationPlayer          = %AnimationPlayer
@onready var marker_2D : Marker2D                        = %Marker2D
@onready var collision_shape : CollisionShape2D          = %CollisionShape2D
@onready var animated_sprite : AnimatedSprite2D          = %AnimatedSprite2D
@onready var food_tick_timer : Timer                     = %foodTickTimer
@onready var cooking_pot_sfx : AudioStreamPlayer2D       = %cookingPotSFX
@onready var vegetable_collected_sfx : AudioStreamPlayer2D = %vegetableCollectedSFX

enum MACHINE{
	INACTIVE, 
	BUILDING,
	COOKING, 
}
@onready var state := MACHINE.INACTIVE

func get_marker_position() -> Vector2:
	return marker_2D.global_position

func build() -> void:
	animation_player.play("spawn")
	state = MACHINE.BUILDING
	await animation_player.animation_finished
	collision_shape.set_deferred("disabled", false)
	food_tick_timer.start()
	animation_player.play("loop")
	cooking_pot_sfx.play()
	state = MACHINE.COOKING

func on_collected() -> void:
	Global.current_food_points += food_per_veggie
	(GlobalFloatingTextControl as floatingTextControl).push_floating_text("+5", marker_2D.global_position)
	#floating_text_control.push_floating_text("+5")
	
	vegetable_collected_sfx.pitch_scale = randf_range(0.75, 1.25)
	vegetable_collected_sfx.play()
	
	var random_scale := randf_range(1.2, 1.4)
	if collected_tweener:
		collected_tweener.kill()
	collected_tweener = create_tween().set_trans(Tween.TRANS_QUAD)
	collected_tweener.tween_property(animated_sprite, "scale", Vector2(random_scale, random_scale), 0.25).set_ease(Tween.EASE_OUT)
	collected_tweener.tween_property(animated_sprite, "scale", Vector2.ONE, 0.25).set_ease(Tween.EASE_IN)

func _on_food_tick_timer_timeout() -> void:
	Global.current_food_points += food_per_timer_tick
	(GlobalFloatingTextControl as floatingTextControl).push_floating_text("+" + str(food_per_timer_tick), marker_2D.global_position)

func _on_nearby_vegetables_area_area_entered(area: Area2D) -> void:
	if area is not vegetableBase:
		return
	if not assigned_cooker:
		return
	assigned_cooker.pick_vegetable_array_queue.append(area as vegetableBase)
