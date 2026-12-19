extends Control

var default_scene = preload("res://scenes/lobby_menu.tscn")

func transition_to_scene(scene: PackedScene):
	%anim.play("in")
	await %anim.animation_finished
	%current_scene.get_child(0).queue_free()
	%current_scene.add_child(scene.instantiate())
	%anim.play("out")

func load_default() -> void:
	%current_scene.add_child(default_scene.instantiate())
	%anim.play("out")
