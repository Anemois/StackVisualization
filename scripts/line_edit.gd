extends LineEdit
var old_text := ""

func _ready() -> void:
	self.text_changed.connect(_check)

func _check(text: String) -> void:
	if text.is_empty() or text.is_valid_int():
		old_text = text
	else:
		self.text = old_text

func reset_text():
	old_text = ""
	text = ""
