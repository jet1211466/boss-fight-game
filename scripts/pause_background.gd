extends CanvasLayer
var playAnimation = false
var alreadyPaused = false
var isTransitioning = false
@onready var pauseBGSprite = $pauseBGSprite
@onready var fadeinBG = $"../fadein/fadeincolor"
@onready var shopButton = $CenterContainer/VBoxContainer/shop

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("pause") and not alreadyPaused and not isTransitioning:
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
		isTransitioning = true
		visible = true
		pauseBGSprite.modulate.a = 0.0
		var tween = create_tween()
		tween.tween_property(pauseBGSprite, "modulate:a", 0.8, 0.1)
		await tween.finished
		isTransitioning = false
	elif playAnimation and not get_tree().paused:
		isTransitioning = true
		var tween = create_tween()
		tween.tween_property(pauseBGSprite, "modulate:a", 0.0, 0.1)
		await tween.finished
		visible = false
		isTransitioning = false


func _on_shop_shop_pressed() -> void:
	fadeinBG.trigger()


func _on_mainmenu_main_menu_pressed() -> void:
	fadeinBG.trigger()


func _on_settings_settings_pressed() -> void:
	fadeinBG.trigger()
