extends Node2D

@onready var tree: Node2D = $Tree

var arr = [1, 2]

func swap(a, b):
	tree.swap(a, b)

func _on_insert_button_pressed() -> void:
	pass # Replace with function body.
