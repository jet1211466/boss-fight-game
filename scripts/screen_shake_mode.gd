extends Control
@onready var label = $"HBoxContainer/screenShakeLabel"
var screenShakeVal: int = 0

func screenShakeModeChange():
	if screenShakeVal == 0:
		ScreenShakeToggle.toggle = 0
		label.text = "On"
	elif screenShakeVal == 1:
		ScreenShakeToggle.toggle = 1
		label.text = "Off"
