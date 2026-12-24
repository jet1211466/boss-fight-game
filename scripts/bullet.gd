extends Area2D
const SPEED = 900.0
var bosses = [bossGrumbleton, bossLemon, bossCupcake]
var direction = Vector2.ZERO

func _ready() -> void:
	if CurrentGameStatus.currentGun == 1:
		$bulletSprite2.visible = false
		$bulletSprite3.visible = false
	elif CurrentGameStatus.currentGun == 2:
		$bulletSprite.visible = false
		$bulletSprite3.visible = false
	elif CurrentGameStatus.currentGun == 3:
		$bulletSprite.visible = false
		$bulletSprite2.visible = false

func _process(delta: float) -> void:
	position += direction * SPEED * delta



func _on_body_entered(body: Node2D) -> void:
	for boss in bosses:
		if is_instance_of(body, boss):
			if CurrentGameStatus.currentGun != 4:
				body.currentHealth -= 5
			else:
				body.currentHealth -= randi_range(50, 55)
			body.hurt()
			queue_free()
