extends Button
@onready var pauseBackground = $"../../.."

func _on_pressed() -> void:
	pauseBackground.alreadyPaused = false
	pauseBackground.playAnimation = true
	pauseBackground.toggle_pause()
