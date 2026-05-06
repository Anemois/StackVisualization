extends Sprite2D
@onready var line_edit: LineEdit = $LineEdit

var last_talk = 0

func _process(delta: float) -> void:
	if(Time.get_ticks_msec() - last_talk > 2000):
		line_edit.text = ""

func speak(text):
	line_edit.text = str(text)
	last_talk = Time.get_ticks_msec()
