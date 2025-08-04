class_name DemonStatue
extends StaticBody2D

var stone_shake_decay := 0.8
var stone_shake_max_offset := Vector2(32, 32)
var stone_trauma := 0.0
var stone_trauma_power := 2
var stone_max_roll := 0.5

@onready var stone_sprite : Sprite2D = %stoneSprite
@onready var center_marker : Marker2D = %CenterMarker
@onready var hitSFX : AudioStreamPlayer2D = %hitSFX

func hit(damage := 0) -> void:
	add_stone_trauma(0.35)
	(GlobalFloatingTextControl as floatingTextControl).push_jumping_text(str(damage) + "!", center_marker.global_position, randf_range(1.25, 1.5))
	hitSFX.pitch_scale = randf_range(0.75, 1.25)
	hitSFX.play()
	

func add_stone_trauma(amount := 0.25) -> void:
	stone_trauma = min(stone_trauma + amount, 1)

func _process(delta: float) -> void:
	if stone_trauma:
		stone_trauma = max(stone_trauma - stone_shake_decay * delta, 0)
		shake()

func shake() -> void:
	var amount := pow(stone_trauma, stone_trauma_power)
	stone_sprite.rotation = stone_max_roll * amount * randf_range(-1, 1)
	stone_sprite.offset.x = stone_shake_max_offset.x * amount * randf_range(-1, 1)
	stone_sprite.offset.y = stone_shake_max_offset.y * amount * randf_range(-1, 1)
