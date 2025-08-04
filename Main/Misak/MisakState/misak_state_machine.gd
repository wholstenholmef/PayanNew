class_name MisakStateMachine
extends StateMachine

@onready var BOARDING_CHIVA : misakState    = get_node_or_null("BoardingChiva")
@onready var IDLE           : misakState    = get_node_or_null("Idle")
@onready var WANDERING      : misakState    = get_node_or_null("Wandering")
@onready var ATTACKING      : misakState    = get_node_or_null("Attacking")
@onready var COOKING        : misakState    = get_node_or_null("Cooking")
@onready var PICKING_VEGETABLE : misakState = get_node_or_null("PickingVegetable")

@onready var level_node : MainLevel = get_node("/root/MainLevel") as MainLevel
