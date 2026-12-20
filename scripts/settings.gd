extends Button
signal settingsPressed
@onready var bossfight: Node2D = $"../../../.."

func _on_pressed() -> void:
	settingsPressed.emit()
	await get_tree().create_timer(0.5).timeout
	get_tree().paused = false
	get_tree().change_scene_to_file("res://scenes/settings.tscn")

	if Gold.goldExpected != 0:
		Gold.gold = Gold.goldExpected
		Gold.goldExpected = 0
