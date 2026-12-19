extends Node

func add_player(id: int):
	if %players.has_node(str(id)): return
	%players.add_child(player.new(id))

func get_player(id: int) -> Node:
	if !%players.has_node(str(id)):
		printerr("player %d doesnt exist" % id)
		return
	return %players.get_node(str(id))

func get_all_players(): return %players.get_children()

func clear_players():
	for i in %players.get_children():
		i.queue_free()

func regenerate_player_cards():
	for i in %players.get_children():
		i.new_card()
