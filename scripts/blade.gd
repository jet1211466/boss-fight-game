extends Area2D
class_name Blade
var tween: Tween

func _ready() -> void:
	$Timer.timeout.connect(onTimerTimeout)

func onTimerTimeout() -> void:
	goDown()

func goDown():
	tween = create_tween()
	tween.tween_property(self, "position:y", 1100, 0.9)

func _process(delta: float) -> void:
	rotate(delta * 10.0)
	if position.y > 1000:
		queue_free()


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
