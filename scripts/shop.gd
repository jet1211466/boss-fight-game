extends Button
signal shopPressed

func _on_pressed() -> void:
	shopPressed.emit()
	await get_tree().create_timer(0.5).timeout
	get_tree().paused = false
	get_tree().change_scene_to_file("res://scenes/shop.tscn")

	Gold.gold = Gold.goldOrigin
