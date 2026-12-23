extends Blade

func _process(_delta: float) -> void:
	if position.y > 1000:
		queue_free()
