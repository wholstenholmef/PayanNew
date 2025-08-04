class_name customCursor extends AnimatedSprite2D

@export var active := true

var click_wave_index : int = 0
var click_vfx_index : int = 0
@onready var wave_sprite_array : Array[Node]  = $waveSpriteNode.get_children()
@onready var click_sprite_array : Array[Node] = $clickSpriteVFX.get_children() 

func _process(delta: float) -> void:
	if !active:
		return
	var frame_texture : Texture2D = sprite_frames.get_frame_texture(animation, frame)
	Input.set_custom_mouse_cursor(frame_texture, Input.CURSOR_ARROW, Vector2(6, 14))#, Vector2(6, 14)

func set_cursor_animation(target_cursor := "default") -> void:
	if !sprite_frames.has_animation(target_cursor):
		play("default")
	play(target_cursor)

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		var mouse_event : InputEventMouseButton = event
		if mouse_event.button_index == MOUSE_BUTTON_LEFT:
			if mouse_event.pressed:
				clickWaveVFX()
				clickVFX()
				if animation == "default":
					play("default_click")
			else:
				if animation == "default_click":
					play("default")

func clickWaveVFX() -> void:
	var wave_sprite := wave_sprite_array[click_wave_index] as AnimatedSprite2D
	wave_sprite.global_position = get_global_mouse_position() 
	wave_sprite.rotation_degrees = randi_range(-360, 360)
	wave_sprite.play("default")
	click_wave_index += 1
	if click_wave_index > 4:
		click_wave_index = 0

func clickVFX() -> void:
	var click_sprite := click_sprite_array[click_vfx_index] as AnimatedSprite2D
	click_sprite.global_position = get_global_mouse_position() 
	click_sprite.rotation_degrees = randi_range(-360, 360)
	click_sprite.play("default" + str(randi_range(1, 3)))
	click_vfx_index += 1
	if click_vfx_index > 2:
		click_vfx_index = 0
