extends Control

var rng = RandomNumberGenerator.new()
enum states {throwing, idle}
@export var state := states.idle
@export var number = 1

@export var outline_color: Color
@export var infill_color: Color

func throw() -> int:
	state = states.throwing
	var spins = rng.randi_range(16, 24)
	for i in range(0, spins):
		number = rng.randi_range(1, 6)
		%dice_state_animations.play(str(number))
		await get_tree().create_timer(pow(i * 0.21, 4) / 1000).timeout
	state = states.idle
	return number

func _ready() -> void:
	%dots.modulate = outline_color
	%infill.modulate = infill_color
	%outline.modulate = outline_color
