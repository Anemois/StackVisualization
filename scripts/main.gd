extends Node2D
@onready var stack: Node2D = $Stack

var stk = []
@onready var talker: Sprite2D = $Talker

func insert(val: int):
	if(val == -59861723):
		talker.speak("Please enter a number!") 
	else:
		stk.append(val)
		stack.insert(val)
		talker.speak("%s Was Inserted" % str(val)) 
	
func pop():
	if(!stk.is_empty()):
		talker.speak("%s Was Removed" % str(stk[stk.size()-1])) 
		stk.remove_at(stk.size()-1)
		stack.pop()
	else:
		talker.speak("ITS EMPTYYYY")
	
func peep():
	if(!stk.is_empty()):
		talker.speak("Top is : %s" % stk[stk.size()-1])
		return 
	else:
		talker.speak("ITS EMPTYYYY")
		return -1
