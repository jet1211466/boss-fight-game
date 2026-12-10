extends TextureButton
@onready var fadein = $"../fadein/fadeincolor"

func _on_mouse_entered() -> void:
	var tween = create_tween()
	tween.tween_property(self, "scale", Vector2(1.2, 1.2), 0.2).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	tween.parallel().tween_property(self, "rotation_degrees", 5.0, 0.2)


func _on_mouse_exited() -> void:
	var tween = create_tween()
	tween.tween_property(self, "scale", Vector2(1.0, 1.0), 0.2).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	tween.parallel().tween_property(self, "rotation_degrees", 0.0, 0.2)


func _on_pressed() -> void:
	fadein.trigger()
	await get_tree().create_timer(0.5).timeout
	get_tree().change_scene_to_file("res://scenes/mainmenu.tscn")
