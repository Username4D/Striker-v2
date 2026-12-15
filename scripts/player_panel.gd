extends Control

@export var infill_color: Color
@export var outline_color: Color

func _ready() -> void:
	$panel_infill.self_modulate = infill_color
	$panel_outline.self_modulate = outline_color
