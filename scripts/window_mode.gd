extends Control
@onready var label = $'HBoxContainer/windowModeLabel'
var windowModeVal: int = 0

func windowModeChange():
	if windowModeVal == 0:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
		label.text = "Fullscreen"
	elif windowModeVal == 1:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
		label.text = "Windowed"
