extends Area2D
var tween: Tween

func _ready() -> void:
	tween = create_tween()
	tween.tween_property(self, "position", position - Vector2(0, 50), 0.3).set_ease(Tween.EASE_OUT)
	tween.parallel().tween_property(self, "modulate:a", 1.0, 0.4)
	tween.tween_interval(0.4)
	tween.tween_property(self, "position", position + Vector2(0, 300), 0.25).set_ease(Tween.EASE_IN)
	tween.parallel().tween_property(self, "modulate:a", 0.0, 0.3)
	tween.tween_callback(queue_free)


func _on_body_entered(body: Node2D) -> void:
	if body is Player and body.shieldOn == false:
		body.currentHealth -= 10
		body.hurt()


func destruct():
	if tween:
		tween.kill()

	$CollisionShape2D.set_deferred("disabled", true)
	tween = create_tween()
	tween.tween_property(self, "scale", Vector2(4.1, 4.1), 0.5).set_trans(Tween.TRANS_BOUNCE)
	tween.tween_property(self, "scale", Vector2(0.0, 0.0), 0.2).set_ease(Tween.EASE_OUT)
	tween.tween_callback(queue_free)
