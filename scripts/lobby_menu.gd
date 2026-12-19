extends Control

func _process(delta: float) -> void:
	%top.position.y = (648 - get_viewport_rect().size.y) / 2
	%bottom.position.y =(648 - get_viewport_rect().size.y) / -2
	%start_button.self_modulate.a = move_toward(%start_button.self_modulate.a, int(should_show_start_button), delta * 8)

var should_show_start_button = false

func _on_start_button_pressed() -> void:
	if !should_show_start_button: return
	PlayerHandler.clear_players()
	await get_tree().process_frame
	await get_tree().process_frame
	for i in %top.get_children() + %bottom.get_children():
		if i.toggled: PlayerHandler.add_player(int(i.name))
	GlobalViewport.transition_to_scene(load("res://scenes/gameplay_scene.tscn"))
	
	

func _ready() -> void:
	for i in %top.get_children() + %bottom.get_children():
		i.state_changed.connect(func():
			var enabled = 0
			for n in %top.get_children() + %bottom.get_children():
				if n.toggled: enabled += 1
			should_show_start_button = enabled >= 2
		)
