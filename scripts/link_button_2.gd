extends LinkButton
@onready var sprite = $github

func _on_mouse_entered() -> void:
	sprite.mouseEntered()


func _on_mouse_exited() -> void:
	sprite.mouseExited()
