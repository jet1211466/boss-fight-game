extends Control
var selected = 1

# gun variables
@onready var chococookie = $chococookie
@onready var chocoCookieBuyButton = $chococookie/info/buychocolate
@onready var strawberrycookie = $strawberrycookie
@onready var strawberryCookieBuyButton = $strawberrycookie/info/buystrawberry
@onready var vanillacookie = $vanillacookie
@onready var vanillaCookieBuyButton = $vanillacookie/info/buyvanilla

# item variables
@onready var apple = $apple
@onready var appleButton = $apple/info/buyapple
@onready var burrito = $burrito
@onready var burritoButton = $burrito/info/buyburrito

func _ready() -> void:
	chococookie.modulate.a = 0.0
	strawberrycookie.modulate.a = 0.0
	vanillacookie.modulate.a = 0.0
	apple.modulate.a = 0.0
	burrito.modulate.a = 0.0

func _process(_delta: float) -> void:
	if selected == 1:
		chocoCookie()
	if selected == 2:
		strawberryCookie()
	if selected == 3:
		vanillaCookie()
	if selected == 4:
		itemApple()
	if selected == 5:
		itemBurrito()


func chocoCookie():
	chococookie.visible = true

	strawberrycookie.visible = false
	strawberryCookieBuyButton.disabled = true

	vanillacookie.visible = false
	vanillaCookieBuyButton.disabled = true

	apple.visible = false
	appleButton.disabled = true
	burrito.visible = false
	burritoButton.disabled = true

	animationLeave(strawberrycookie)
	animationLeave(vanillacookie)
	animationLeave(apple)
	animationLeave(burrito)
	animationShow(chococookie)

func strawberryCookie():
	chococookie.visible = false

	strawberrycookie.visible = true
	strawberryCookieBuyButton.disabled = false

	vanillacookie.visible = false
	vanillaCookieBuyButton.disabled = true

	apple.visible = false
	appleButton.disabled = true
	burrito.visible = false
	burritoButton.disabled = true

	animationLeave(chococookie)
	animationLeave(vanillacookie)
	animationLeave(apple)
	animationLeave(burrito)
	animationShow(strawberrycookie)

func vanillaCookie():
	chococookie.visible = false

	strawberrycookie.visible = false
	strawberryCookieBuyButton.disabled = true

	vanillacookie.visible = true
	vanillaCookieBuyButton.disabled = false

	apple.visible = false
	appleButton.disabled = true
	burrito.visible = false
	burritoButton.disabled = true

	animationLeave(strawberrycookie)
	animationLeave(chococookie)
	animationLeave(apple)
	animationLeave(burrito)
	animationShow(vanillacookie)

func itemApple():
	chococookie.visible = false

	strawberrycookie.visible = false
	strawberryCookieBuyButton.disabled = true

	vanillacookie.visible = true
	vanillaCookieBuyButton.disabled = false

	apple.visible = true
	appleButton.disabled = false
	burrito.visible = false
	burritoButton.disabled = true

	animationLeave(strawberrycookie)
	animationLeave(chococookie)
	animationLeave(vanillacookie)
	animationLeave(burrito)
	animationShow(apple)

func itemBurrito():
	chococookie.visible = false

	strawberrycookie.visible = false
	strawberryCookieBuyButton.disabled = true

	vanillacookie.visible = true
	vanillaCookieBuyButton.disabled = false

	apple.visible = false
	appleButton.disabled = true
	burrito.visible = true
	burritoButton.disabled = false

	animationLeave(strawberrycookie)
	animationLeave(chococookie)
	animationLeave(vanillacookie)
	animationLeave(apple)
	animationShow(burrito)

func animationShow(item):
	var tween = create_tween()
	tween.tween_property(item, "modulate:a", 1.0, 0.2)
	tween.parallel().tween_property(item, "position:y", position.y - 10.0, 0.2)

func animationLeave(item):
	var tween = create_tween()
	tween.tween_property(item, "modulate:a", 0.0, 0.2)
	tween.parallel().tween_property(item, "position:y", position.y + 10.0, 0.2)
