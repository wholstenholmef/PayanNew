extends Control

@export var main_panel_movement_locked := false

var input_drag  := Vector2.ZERO
var main_panel_tweener : Tween

@onready var screen_margin_left_color : ColorRect  = %screenMarginLeft.get_node("ColorRect")
@onready var screen_margin_right_color : ColorRect = %screenMarginRight.get_node("ColorRect")
@onready var main_panel_control : Control          = %mainPanelControl
@onready var main_panel_margin : MarginContainer   = %mainPanelMargin
@onready var food_points_label : RichTextLabel     = %foodPointsLabel
@onready var main_camera : mainCamera              = get_viewport().get_camera_2d()

func _ready() -> void:
	screen_margin_left_color.modulate.a = 0
	screen_margin_right_color.modulate.a = 0
	if main_panel_movement_locked:
		pass

func _process(delta: float) -> void:
	food_points_label.text = str(Global.current_food_points)

func _on_screen_margin_left_gui_input(event: InputEvent) -> void:
	if event is not InputEventMouseMotion:
		return
	var motion_event : InputEventMouseMotion = event
	input_drag.x = motion_event.position.x - 224
	screen_margin_left_color.modulate.a = remap(input_drag.x, 0, -224, 0, 1)
	if main_camera:
		main_camera.drag_motion.x = input_drag.x

func _on_screen_margin_right_gui_input(event: InputEvent) -> void:
	if event is not InputEventMouseMotion:
		return
	var motion_event : InputEventMouseMotion = event
	input_drag.x = motion_event.position.x
	screen_margin_right_color.modulate.a = remap(input_drag.x, 0, 224, 0, 1)
	if main_camera:
		main_camera.drag_motion.x = input_drag.x

func _on_screen_margin_left_mouse_entered() -> void:
	Cursor.set_cursor_animation("arrow_left")

func _on_screen_margin_right_mouse_entered() -> void:
	Cursor.set_cursor_animation("arrow_right")

func _on_screen_margin_mouse_exited() -> void:
	input_drag = Vector2.ZERO
	if main_camera:
		main_camera.drag_motion.x = input_drag.x
	Cursor.set_cursor_animation()
	screen_margin_left_color.modulate.a = 0
	screen_margin_right_color.modulate.a = 0

#Open main panel
func _on_main_panel_control_mouse_entered() -> void:
	tween_main_panel(Vector2.ZERO)

#Close main panel
func _on_main_panel_control_mouse_exited() -> void:
	if main_panel_movement_locked:
		return
	if Rect2(Vector2(), main_panel_control.size).has_point(get_local_mouse_position()):
		return
	tween_main_panel(Vector2(0, 118), Tween.TRANS_BOUNCE)
	
func tween_main_panel(target_position := Vector2(0, 0), custom_trans := Tween.TRANS_QUAD) -> void:
	if main_panel_tweener:
		main_panel_tweener.kill()
	main_panel_tweener = create_tween().set_ease(Tween.EASE_OUT)
	main_panel_tweener.tween_property(main_panel_margin, "position:y", target_position.y, 0.5).set_trans(custom_trans)
