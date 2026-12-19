extends Node

class_name player

@export var id: int
@export var score: int

func new_card():
	for i in $dice_states.get_children():
		i.queue_free()
	var colors = ["RED", "ORANGE", "YELLOW", "GREEN", "BLUE", "PURPLE"]
	colors.shuffle()
	for i in range(1, 7):
		$dice_states.add_child(dice_state.new(7 - i, colors[i - 1], 7 - i))

func _init(i: int = 0) -> void:
	id = i

func _ready() -> void:
	self.name = str(id)
	self.add_child(Node.new())
	self.get_child(0).name = "dice_states"
	await get_tree().process_frame
	new_card()
