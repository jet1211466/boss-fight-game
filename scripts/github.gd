extends TextureRect

func _ready() -> void:
	pivot_offset_ratio = Vector2(0.5, 0.5)

func mouseEntered():
	var tween = create_tween()
	tween.tween_property(self, "scale", Vector2(0.7, 0.7), 0.1).set_trans(Tween.TRANS_BOUNCE).set_ease(Tween.EASE_OUT)


func mouseExited():
	var tween = create_tween()
	tween.tween_property(self, "scale", Vector2(0.62, 0.62), 0.1).set_trans(Tween.TRANS_BOUNCE).set_ease(Tween.EASE_OUT)
