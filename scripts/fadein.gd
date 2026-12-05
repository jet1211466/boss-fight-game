extends ColorRect

func _ready() -> void:
	modulate.a = 0.0

func trigger():
	mouse_filter = Control.MOUSE_FILTER_STOP
	var tween = create_tween()
	tween.tween_property(self, "modulate:a", 1.0, 0.3)
	mouse_filter = MOUSE_FILTER_IGNORE
