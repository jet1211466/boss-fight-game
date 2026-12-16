extends Control
@onready var label = $"HBoxContainer/screenShakeLabel"
var screenShakeVal = ScreenShakeToggle.toggle

func screenShakeModeChange():
	if screenShakeVal == 0:
		ScreenShakeToggle.toggle = 0
		label.text = "On"
	elif screenShakeVal == 1:
		ScreenShakeToggle.toggle = 1
		label.text = "Off"

func _ready() -> void:
	if screenShakeVal == 0:
		label.text = "On"
	elif screenShakeVal == 1:
		label.text = "Off"
