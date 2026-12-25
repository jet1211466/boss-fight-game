extends LinkButton
@onready var sprite = $discord

func _on_mouse_entered() -> void:
	sprite.mouseEntered()


func _on_mouse_exited() -> void:
	sprite.mouseExited()
