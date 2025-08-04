class_name MisakGuard
extends MisakCharacter

var custom_walk_animation := "Guard/walk"
var attack_animations : Array[String] = ["Guard/cane_attack_01",
"Guard/cane_attack_02",
"Guard/cane_attack_03"]

@onready var swing_SFX : AudioStreamPlayer2D = %swingSFX

func play_swing_SFX() -> void:
	swing_SFX.pitch_scale = randf_range(0.75, 1.25)
	swing_SFX.play()
