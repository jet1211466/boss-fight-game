extends Sprite2D
var tween: Tween

func flash():
	if tween:
		tween.kill()
	modulate.a = 0.5
	tween = create_tween()
	tween.tween_property(self, "modulate:a", 0, 0.25)
