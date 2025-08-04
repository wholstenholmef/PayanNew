extends Node2D

@export var max_current_vegetables := 3

var vegetable_base : PackedScene = preload("res://Main/Farming/vegetableBase/vegetableBase.tscn")
enum MACHINE {
	SPAWNING,
	GROWING, 
	HOLD
}
@onready var state := MACHINE.SPAWNING
@onready var animation_player : AnimationPlayer = $AnimationPlayer
@onready var plant_sprite : Sprite2D            = %plantSprite
@onready var vegetable_node : Node2D            = %vegetableNode
@onready var delay_spawn_timer : Timer          = $delaySpawnTimer
@onready var vegetable_pop_SFX : AudioStreamPlayer2D = %vegetablePopSFX

@onready var inactive_vegetables : Array[Node] = %vegetableNode.get_children()

func _ready() -> void:
	#modulate.a = 0
	for vegetable : vegetableBase in inactive_vegetables:
		vegetable.inactive.connect(on_vegetable_inactive)
	await get_tree().create_timer(randf_range(0.5, 2.0)).timeout
	animation_player.play("spawn")
	#modul
	#delay_spawn_timer.wait_time = randf_range(0.7, 2)

func on_vegetable_inactive(vegetable : vegetableBase) -> void:
	inactive_vegetables.append(vegetable)
	start_growing()

func produce_plant() -> void:
	if inactive_vegetables.is_empty():
		return
	var spawned_vegetable : vegetableBase = inactive_vegetables[0]
	inactive_vegetables.erase(spawned_vegetable)
	spawned_vegetable.global_position = self.global_position
	spawned_vegetable.spawn()
	vegetable_pop_SFX.pitch_scale = randf_range(0.75, 1.25)
	vegetable_pop_SFX.play()
	#var vegetable_instance : vegetableBase = vegetable_base.instantiate()
	#vegetable_node.add_child(vegetable_instance)

func start_growing() -> void:
	state = MACHINE.GROWING
	animation_player.play("grow_animation")
	animation_player.speed_scale = randf_range(0.75, 1.1)

func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	match anim_name:
		"spawn":
			start_growing()
		"grow_animation":
			#if has_max_vegetables() == true:
				#state = MACHINE.HOLD
				#return
			#produce_plant()
			if inactive_vegetables.is_empty():
				state = MACHINE.HOLD
			else:
				animation_player.play("grow_animation")

func has_max_vegetables() -> bool:
	if vegetable_node.get_child_count() >= max_current_vegetables:
		return true
	return false

func _on_delay_spawn_timer_timeout() -> void:
	animation_player.play("spawn")
	show()
