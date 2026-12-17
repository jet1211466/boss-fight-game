extends Area2D
@onready var player = $".."

func _on_area_entered(area: Area2D) -> void:
	if area is Blade and visible:
		area.destruct()


func trigger():
	visible = true
	await get_tree().create_timer(10.0).timeout
	visible = false
	player.shieldOn = false
