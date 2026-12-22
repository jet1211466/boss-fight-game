extends Button
@onready var buySFX = $"../../../buysound"

func _ready() -> void:
	pivot_offset_ratio = Vector2(0.5, 0.5)


func _on_mouse_entered() -> void:
	var tween = create_tween()
	tween.tween_property(self, "scale", Vector2(1.05, 1.05), 0.05)


func _on_pressed() -> void:
	if Gold.gold >= 100 and CurrentGameStatus.vanillaGunBought == false:
		Gold.gold -= 100
		buySFX.play()
		CurrentGameStatus.vanillaGunBought = true
	if CurrentGameStatus.vanillaGunBought and CurrentGameStatus.currentGun != 3:
		CurrentGameStatus.currentGun = 3
		var tween = create_tween()
		tween.tween_property(self, "scale", Vector2(1.0, 1.0), 0.05)
		tween.tween_property(self, "scale", Vector2(1.05, 1.05), 0.05)


func _on_mouse_exited() -> void:
	var tween = create_tween()
	tween.tween_property(self, "scale", Vector2(1.0, 1.0), 0.05)


func _process(_delta: float) -> void:
	if CurrentGameStatus.vanillaGunBought == true and CurrentGameStatus.currentGun == 3:
		text = "EQUPPED"
	elif CurrentGameStatus.vanillaGunBought == true and CurrentGameStatus.currentGun != 3:
		text = "EQUIP"
	elif CurrentGameStatus.vanillaGunBought == false:
		text = "BUY - 100g"
