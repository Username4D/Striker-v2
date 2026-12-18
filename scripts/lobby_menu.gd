extends Control

func _process(delta: float) -> void:
	%top.position.y = (648 - get_viewport_rect().size.y) / 2
	%bottom.position.y =(648 - get_viewport_rect().size.y) / -2
