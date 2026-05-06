class_name NODE_OBJ extends Node2D

@onready var label: Label = $Label
@onready var sprite_2d: Sprite2D = $Sprite2D

func _ready() -> void:
	sprite_2d.texture = sprite_2d.texture.duplicate()
	sprite_2d.texture.gradient = sprite_2d.texture.gradient.duplicate()

func change_text(val):
	label.text = str(val)

func change_color(rgb):
	var grad: GradientTexture2D = sprite_2d.texture
	grad.gradient.set_color(0, Color(rgb.x, rgb.y, rgb.z))
	
func end_urself():
	change_color(Vector3(255, 0, 0))
	await get_tree().create_timer(1.0).timeout
	queue_free()
