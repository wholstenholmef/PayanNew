class_name StateMachine
extends Node

@export var initial_state : State = null
@onready var misak_node : MisakCharacter = get_parent() as MisakCharacter
var state : State

func _ready() -> void:
	if initial_state: state = initial_state
	else:
		if get_children().is_empty(): 
			return
		state = get_child(0)
	
	for state_node : State in find_children("*", "State"):
		state_node.finished.connect(transition_to_next_state)
	await owner.ready
	state.enter()

func transition_to_next_state(target_state : State = null) -> void:
	if not target_state:
		printerr("Estado no existe")
		return
	var previous_state := state
	previous_state.exit()
	state = target_state
	if misak_node:
		misak_node.state = state
	state.enter(previous_state)
	#print("Misak transicion estado:" + state.name)

func _physics_process(delta: float) -> void:
	state.physics_update(delta)
