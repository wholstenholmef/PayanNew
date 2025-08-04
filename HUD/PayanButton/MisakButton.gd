extends TextureButton

@export_enum("Guard", "Cooker") var assigned_unit := "Guard"
@export var unit_price : int = 25
@export var unit_cooldown : float = 3.0

@onready var border_texture : TextureRect     = %borderTexture
@onready var unit_icon_texture  : TextureRect =  %unitIconTexture
@onready var unit_price_label : Label         = %Label
@onready var cooldown_color : ColorRect       = %cooldownColor
@onready var boughtSFX : AudioStreamPlayer    = %BoughtSFX

var on_cooldown := false
var button_tweener : Tween
var cooldown_tweener : Tween

signal unit_bought

func _ready() -> void:
	await get_tree().process_frame
	border_texture.global_position = cooldown_color.global_position
	unit_price_label.text = str(unit_price)
	
	var chiva_node : Chiva = get_tree().get_first_node_in_group("Chiva")
	if chiva_node:
		unit_bought.connect(chiva_node.deploy_misak)

func _on_pressed() -> void:
	if Global.current_food_points < unit_price:
		(GlobalFloatingTextControl as floatingTextControl).push_floating_text("¡No hay comida!")
		return
	Global.current_food_points -= unit_price
	unit_bought.emit(assigned_unit)
	set_deferred("disabled", true)
	on_cooldown = true
	cooldown_color.scale.y = 1 
	tween_button(Vector2.ONE)
	boughtSFX.pitch_scale = randf_range(0.8, 1.2)
	boughtSFX.play()
	(GlobalFloatingTextControl as floatingTextControl).push_floating_text("¡Reclutado!")
	border_texture.hide()
	
	if cooldown_tweener:
		cooldown_tweener.kill()
	cooldown_tweener = create_tween()
	cooldown_tweener.tween_property(cooldown_color, "scale:y", 0, unit_cooldown)
	await cooldown_tweener.finished
	set_deferred("disabled", false)
	on_cooldown = false

func _on_mouse_entered() -> void:
	if on_cooldown : return
	tween_button(Vector2(1.25, 1.25))
	border_texture.show()

func _on_mouse_exited() -> void:
	tween_button(Vector2.ONE)
	border_texture.hide()

func tween_button(target_scale := Vector2.ONE) -> void:
	if button_tweener:
		button_tweener.kill()
	button_tweener = create_tween().set_parallel().set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_QUAD)
	button_tweener.tween_property(self, "scale", target_scale, 0.2)
	button_tweener.tween_property(border_texture, "scale", target_scale, 0.2)
	button_tweener.tween_property(unit_icon_texture, "scale", target_scale, 0.2)
	
