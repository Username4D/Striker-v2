extends Control

func _ready() -> void:
	await get_tree().process_frame
	GlobalViewport.load_default()
	await get_tree().process_frame
	self.queue_free()
