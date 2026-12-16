extends Control
@onready var label = $'HBoxContainer/windowModeLabel'
var windowModeVal = WindowModeVariable.windowModeVal

func windowModeChange():
	if windowModeVal == 0:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_EXCLUSIVE_FULLSCREEN)
		WindowModeVariable.windowModeVal = 0
		label.text = "Fullscreen"
	elif windowModeVal == 1:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
		DisplayServer.window_set_size(Vector2i(1152, 648))
		WindowModeVariable.windowModeVal = 1
		label.text = "Windowed"

func _ready() -> void:
	if windowModeVal == 0:
		label.text = "Fullscreen"
	elif windowModeVal == 1:
		label.text = "Windowed"
