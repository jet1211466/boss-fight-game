extends TextureButton
@onready var windowMode = $"../.."


func _ready() -> void:
	pivot_offset_ratio = Vector2(0.5, 0.5)

func _on_mouse_entered() -> void:
	var tween = create_tween()
	tween.tween_property(self, "scale", Vector2(1.2, 1.2), 0.2).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)


func _on_mouse_exited() -> void:
	var tween = create_tween()
	tween.tween_property(self, "scale", Vector2(1.0, 1.0), 0.2).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)


func _on_pressed() -> void:
	var tween = create_tween()
	tween.tween_property(self, "scale", Vector2(0.9, 0.9), 0.1).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	tween.tween_property(self, "scale", Vector2(1.2, 1.2), 0.1).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)

	if windowMode.windowModeVal == 0:
		windowMode.windowModeVal = 1
		windowMode.windowModeChange()
	elif windowMode.windowModeVal == 1:
		windowMode.windowModeVal = 0
		windowMode.windowModeChange()
