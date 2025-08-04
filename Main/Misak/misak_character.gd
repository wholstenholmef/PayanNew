class_name MisakCharacter
extends CharacterBase

@onready var state_machine : StateMachine = %stateMachine
@onready var state := state_machine.state

@onready var head_sprite : Sprite2D    = %headSprite

func _ready() -> void:
	if (head_sprite.vframes * head_sprite.hframes) != 1:
		head_sprite.frame = randi_range(0, 2)

func _physics_process(delta: float) -> void:
	if state is misakStateBoardingChiva:
		return
	super(delta)

func jump_from_chiva(target_position : Vector2) -> void:
	if state is misakStateBoardingChiva:
		var boarding_chiva_state : misakStateBoardingChiva = state
		boarding_chiva_state.jump_from_chiva(target_position)
