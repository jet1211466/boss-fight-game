extends Control
@onready var label = $'HBoxContainer/windowModeLabel'
var windowModeVal: int = 0

func windowModeChange():
	if windowModeVal == 0:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_EXCLUSIVE_FULLSCREEN)
	elif windowModeVal == 1:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
		DisplayServer.window_set_size(Vector2i(1152, 648))

func _process(_delta: float) -> void:
	if windowModeVal == 0:
		WindowModeVariable.windowModeVal = 0
		label.text = "Fullscreen"
	elif windowModeVal == 1:
		WindowModeVariable.windowModeVal = 0
		label.text = "Windowed"
