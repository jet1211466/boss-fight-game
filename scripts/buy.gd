extends Button
@onready var buySFX = $"../../../buysound"

func _ready() -> void:
	pivot_offset_ratio = Vector2(0.5, 0.5)

func _on_mouse_entered() -> void:
	var tween = create_tween()
	tween.tween_property(self, "scale", Vector2(1.05, 1.05), 0.05)


func _on_mouse_exited() -> void:
	var tween = create_tween()
	tween.tween_property(self, "scale", Vector2(1.0, 1.0), 0.05)


func _on_pressed() -> void:
	if CurrentGameStatus.currentGun != 1:
		CurrentGameStatus.currentGun = 1
		var tween = create_tween()
		tween.tween_property(self, "scale", Vector2(1.0, 1.0), 0.05)
		tween.tween_property(self, "scale", Vector2(1.05, 1.05), 0.05)


func _process(_delta: float) -> void:
	if CurrentGameStatus.currentGun == 1:
		text = "EQUPPED"
	else:
		text = "EQUIP"
