extends Button
signal mainMenuPressed
@onready var bossfight: Node2D = $"../../../.."

func _on_pressed() -> void:
	mainMenuPressed.emit()
	await get_tree().create_timer(0.5).timeout
	get_tree().paused = false
	get_tree().change_scene_to_file("res://scenes/mainmenu.tscn")

	if bossfight.doneCollectingCoin == false:
		Gold.gold += Gold.goldOrigin
