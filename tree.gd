extends Node2D
const _1 = preload("uid://b6t2551267wux")

var heap = [$"2", $"1"]

func swap(a, b):
	return

func _ready():
	add_node()

func add_node():
	var new_node = _1.instantiate()
	heap.append(new_node)
	self.add_child(new_node)
	
