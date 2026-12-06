extends Button
@onready var chocoCookie = $"../../../itemPreviewManager/chococookie"
@onready var itemManager = $"../../../itemPreviewManager"

func _on_pressed() -> void:
	itemManager.selected = 5
