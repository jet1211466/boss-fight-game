extends Button
signal settingsPressed

func _on_pressed() -> void:
	settingsPressed.emit()
	await get_tree().create_timer(0.5).timeout
	get_tree().paused = false
	get_tree().change_scene_to_file("res://scenes/settings.tscn")

	Gold.gold = Gold.goldOrigin
