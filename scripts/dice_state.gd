extends Node

class_name dice_state

@export var id = 0
enum display_colors {RED, ORANGE, YELLOW, GREEN, BLUE, PURPLE}
@export var display_color = display_colors.RED
@export var current_number = 0
@export var has_been_set = false
@export var goal_number = 1

func _init(i: int = 0, color: String = "RED", goal_num: int = 1) -> void:
	id = i
	display_color = display_colors.get(color)
	goal_number = goal_num
	self.name = str(id) + "_" + color
