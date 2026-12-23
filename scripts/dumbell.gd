extends Blade

func goDown():
	tween = create_tween()
	tween.tween_property(self, "position:y", 1100, 0.8)

func _process(_delta: float) -> void:
	if position.y > 1000:
		queue_free()
