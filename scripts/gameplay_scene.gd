extends Node2D

func perform_throw():
	# prepare throw
	%press_hints.visible = true
	%roll_button.visible = true
	await %roll_button.pressed
	
	# throw
	%roll_button.visible = false
	%press_hints.visible = false
	for i in %dices.get_children():
		i.throw()
	while %dices.get_children().find_custom(func(x): return x.state == x.states.throwing) != -1:
		await get_tree().process_frame
	
	# decide rethrow
	%post_roll_options.visible = true
	while !%keep.button_pressed and !%redo.button_pressed:
		await get_tree().process_frame
	
	#rethrow
	if %redo.button_pressed:
		%post_roll_options.visible = false
		for i in %dices.get_children():
			if i.number != 1:
				i.throw()
		while %dices.get_children().find_custom(func(x): return x.state == x.states.throwing) != -1:
			await get_tree().process_frame
	
	# post
	%post_roll_options.visible = false

func _process(delta: float) -> void:
	print(get_viewport_rect().size.y)
	%top.position.y = (648 - get_viewport_rect().size.y) / 2
	%bottom.position.y =(648 - get_viewport_rect().size.y) / -2

func _ready() -> void:
	perform_throw()
