extends Area2D
@onready var player = $".."

func _on_area_entered(area: Area2D) -> void:
	print("entered: ", area.name, " group ok: ", area.is_in_group("movingObjects"), " visible: ", visible)
	if area.is_in_group("movingObjects") and visible:
		area.destruct()


func trigger():
	modulate.a = 0.0
	visible = true

	var tween = create_tween()
	tween.tween_property(self, "modulate:a", 1.0, 0.2)
	tween.parallel().tween_property(self, "scale", Vector2(1.2, 1.2), 0.2)
	tween.tween_property(self, "scale", Vector2(1.0, 1.0), 0.2)
	await get_tree().create_timer(10.0).timeout

	visible = false
	player.shieldOn = false
