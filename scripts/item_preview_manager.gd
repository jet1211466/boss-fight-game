extends Control
var selected = 1
@onready var chococookie = $chococookie
@onready var chocoCookieBuyButton = $chococookie/info/buychocolate
@onready var strawberrycookie = $strawberrycookie
@onready var strawberryCookieBuyButton = $strawberrycookie/info/buystrawberry
@onready var vanillacookie = $vanillacookie
@onready var vanillaCookieBuyButton = $vanillacookie/info/buyvanilla

func _ready() -> void:
	chococookie.modulate.a = 0.0
	strawberrycookie.modulate.a = 0.0
	vanillacookie.modulate.a = 0.0

func _process(_delta: float) -> void:
	if selected == 1:
		chocoCookie()
	if selected == 2:
		strawberryCookie()
	if selected == 3:
		vanillaCookie()



func chocoCookie():
	chococookie.visible = true

	strawberrycookie.visible = false
	strawberryCookieBuyButton.disabled = true

	vanillacookie.visible = false
	vanillaCookieBuyButton.disabled = true

	animationLeave(strawberrycookie)
	animationLeave(vanillacookie)
	animationShow(chococookie)

func strawberryCookie():
	chococookie.visible = false

	strawberrycookie.visible = true
	strawberryCookieBuyButton.disabled = false

	vanillacookie.visible = false
	vanillaCookieBuyButton.disabled = true

	animationLeave(chococookie)
	animationLeave(vanillacookie)
	animationShow(strawberrycookie)

func vanillaCookie():
	chococookie.visible = false

	strawberrycookie.visible = false
	strawberryCookieBuyButton.disabled = true

	vanillacookie.visible = true
	vanillaCookieBuyButton.disabled = false

	animationLeave(strawberrycookie)
	animationLeave(chococookie)
	animationShow(vanillacookie)


func animationShow(item):
	var tween = create_tween()
	tween.tween_property(item, "modulate:a", 1.0, 0.2)
	tween.parallel().tween_property(item, "position:y", position.y - 10.0, 0.2)

func animationLeave(item):
	var tween = create_tween()
	tween.tween_property(item, "modulate:a", 0.0, 0.2)
	tween.parallel().tween_property(item, "position:y", position.y + 10.0, 0.2)
