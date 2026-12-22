extends Area2D

func _ready() -> void:
	var tween = create_tween()
	tween.tween_property(self, "position", position - Vector2(0, 50), 0.3).set_ease(Tween.EASE_OUT)
	tween.parallel().tween_property(self, "modulate:a", 1.0, 0.4)
	tween.tween_interval(0.4)
	tween.tween_property(self, "position", position + Vector2(0, 300), 0.25).set_ease(Tween.EASE_IN)
	tween.parallel().tween_property(self, "modulate:a", 0.0, 0.3)
	tween.tween_callback(queue_free)
