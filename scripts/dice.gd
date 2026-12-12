extends Panel

var rng = RandomNumberGenerator.new()

func throw() -> int:
	var spins = rng.randi_range(16, 24)
	var result = 0
	for i in range(0, spins):
		result = rng.randi_range(1, 6)
		%dice_state_animations.play(str(result))
		await get_tree().create_timer(pow(i * 0.21, 4) / 1000).timeout
	return result

func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("ui_up"):
		throw()
