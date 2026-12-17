extends Sprite2D

func _ready() -> void:
	$"goldSound".volume_db = SoundVolumes.sfxVolume
	var startPos = position
	var tween = create_tween()
	tween.tween_property(self, "modulate:a", 1.0, 0.2)
	tween.tween_property(self, "position", startPos - Vector2(0, 50), 0.7).set_ease(Tween.EASE_IN)
	tween.tween_property(self, "position", startPos + Vector2(0, 80), 0.5).set_ease(Tween.EASE_OUT)
	tween.parallel().tween_property(self, "modulate:a", 0.0, 0.5)

	Gold.gold += 1
