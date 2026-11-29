extends CanvasLayer
var playAnimation = false
var alreadyPaused = false
@onready var pauseBGSprite = $pauseBGSprite

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("pause") and alreadyPaused == false:
		handleEscape()


func handleEscape():
	if not alreadyPaused:
		playAnimation = true
		alreadyPaused = true
		toggle_pause()


func toggle_pause():
	var pauseStatus = not get_tree().paused
	get_tree().paused = pauseStatus
	triggerAnimation()

func triggerAnimation():
	if playAnimation and get_tree().paused:
		visible = true
		pauseBGSprite.modulate.a = 0.0
		var tween = create_tween().set_pause_mode(Tween.TWEEN_PAUSE_PROCESS)
		tween.tween_property(pauseBGSprite, "modulate:a", 0.8, 0.1)
	elif playAnimation and not get_tree().paused:
		var tween = create_tween().set_pause_mode(Tween.TWEEN_PAUSE_PROCESS)
		tween.tween_property(pauseBGSprite, "modulate:a", 0.0, 0.1)
		await tween.finished
		visible = false
