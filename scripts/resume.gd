extends Button
@onready var pauseBackground = $"../../.."

func _on_pressed() -> void:
	if pauseBackground.isTransitioning:
		return
	pauseBackground.alreadyPaused = false
	pauseBackground.playAnimation = true
	pauseBackground.toggle_pause()
