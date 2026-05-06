extends Button
@onready var main: Node2D = $"../.."
@onready var line_edit: LineEdit = $LineEdit

func _on_pressed() -> void:
	if(line_edit.text == ""):
		main.insert(-59861723)
	else:
		main.insert(int(line_edit.text))
	line_edit.reset_text()
