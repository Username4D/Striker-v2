extends Control

@export var infill_color: Color
@export var outline_color: Color
@export var accent_color: Color
@export var toggled = false

signal state_changed

func _ready() -> void:
	%panel_infill.modulate = infill_color
	%panel_outline.modulate = outline_color

func _process(delta: float) -> void:
	%remove_button.modulate = outline_color if %remove_button.button_pressed else accent_color
	%add_button.modulate = outline_color if %add_button.button_pressed else accent_color

func _on_add_button_pressed() -> void:
	toggled = true
	state_changed.emit()
	%add_button.process_mode = Node.PROCESS_MODE_DISABLED
	%remove_button.process_mode = Node.PROCESS_MODE_INHERIT
	%anim.play("show_panel", -1, 2)

func _on_remove_button_pressed() -> void:
	toggled = false
	state_changed.emit()
	%add_button.process_mode = Node.PROCESS_MODE_INHERIT
	%remove_button.process_mode = Node.PROCESS_MODE_DISABLED
	%anim.play("hide_panel", -1, 2)
