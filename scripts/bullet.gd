extends Area2D
const SPEED = 900.0
var bosses = [bossGrumbleton, bossLemon]
var direction = Vector2.ZERO

func _process(delta: float) -> void:
	position += direction * SPEED * delta



func _on_body_entered(body: Node2D) -> void:
	for boss in bosses:
		if is_instance_of(body, boss):
			body.currentHealth -= 5
			body.hurt()
			queue_free()
