extends Control

@export var infill_color: Color
@export var outline_color: Color
@export var player: Node

func _ready() -> void:
	%panel_infill.self_modulate = infill_color
	%panel_outline.self_modulate = outline_color

func show_panel(): %anim.play("show_panel")
func hide_panel(): %anim.play("hide_panel")
