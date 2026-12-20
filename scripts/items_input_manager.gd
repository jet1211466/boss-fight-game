extends Node
@onready var player = $"../player"
@onready var playerShield = $"../player/shield"
@onready var appleSprite = $"../itemsManager/slot1/appleSprite"
@onready var burritoSprite = $"../itemsManager/slot2/burritoSprite"
signal appleHeal
signal burritoShield

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("consumeApple") and Itemssetter.apples > 0 and player.currentHealth < 100:
		appleHeal.emit()
		$"../itemsManager/slot1/appleHealSFX".play()
		var tween = create_tween()
		tween.tween_property(appleSprite, "scale", Vector2(1.2, 1.2), 0.2)
		tween.tween_property(appleSprite, "scale", Vector2(1.0, 1.0), 0.2)
	elif event.is_action_pressed("consumeBurrito") and Itemssetter.burritos > 0 and playerShield.visible == false:
		burritoShield.emit()
		$"../itemsManager/slot2/burritoActivateSFX".play()
		var tween = create_tween()
		tween.tween_property(burritoSprite, "scale", Vector2(1.2, 1.2), 0.2)
		tween.tween_property(burritoSprite, "scale", Vector2(1.0, 1.0), 0.2)
