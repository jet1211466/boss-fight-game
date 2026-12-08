extends Button
@onready var fadein = $"../../fadein/fadeincolor"

func _ready() -> void:
	pivot_offset_ratio = Vector2(0.5, 0.5)


func _on_mouse_entered() -> void:
	var tween = create_tween()
	tween.tween_property(self, "scale", Vector2(1.05, 1.05), 0.05)


func _on_mouse_exited() -> void:
	var tween = create_tween()
	tween.tween_property(self, "scale", Vector2(1.0, 1.0), 0.05)


func _on_pressed() -> void:
	fadein.trigger()
	await get_tree().create_timer(0.5).timeout
	get_tree().change_scene_to_file("res://scenes/bossfight.tscn")
