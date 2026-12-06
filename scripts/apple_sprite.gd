extends TextureRect


func _ready() -> void:
	var tween = create_tween().set_loops()
	tween.tween_property(self, "rotation_degrees", 5.0, 0.5)
	tween.tween_property(self, "rotation_degrees", -5.0, 0.5)
