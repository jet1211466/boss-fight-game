extends CanvasLayer
var playAnimation = false
@onready var pauseBGSprite = $pauseBGSprite

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("pause"):
		playAnimation = true
		toggle_pause()
		

func toggle_pause():
	var pauseStatus = not get_tree().paused
	get_tree().paused = pauseStatus
	visible = pauseStatus
	if playAnimation == true:
		var tween = create_tween()
		tween.tween_property(pauseBGSprite, "modulate:a", 0.8, 0.1)
	
