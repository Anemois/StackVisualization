extends Node2D
const NODE_2D = preload("uid://bvjquts7ajf0h")

var stk = []

func insert(val):
	var new_node: NODE_OBJ = NODE_2D.instantiate()
	self.add_child(new_node, true)
	stk.append(new_node)
	new_node.change_text(val)
	new_node.position = Vector2(0, -80*stk.size())
	new_node.change_color(Vector3(0, 100, 100))
	await get_tree().create_timer(1.0).timeout
	new_node.change_color(Vector3(0, 255, 0))
	print(stk)

func pop():
	var temp: NODE_OBJ = stk[stk.size()-1]
	stk.remove_at(stk.size()-1)
	temp.end_urself()
