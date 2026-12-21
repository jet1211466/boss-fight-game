extends ProgressBar
@onready var player = $"../player"
@onready var animationBar = $animationBar
@onready var animationBar2 = $animationBar2
@onready var label = $Label

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	max_value = player.maxHealth
	value = player.currentHealth
	animationBar.max_value = player.maxHealth
	animationBar.value = player.currentHealth
	animationBar2.max_value = player.maxHealth
	animationBar2.value = player.currentHealth


	label.text = str(player.currentHealth) + " / " + str(player.maxHealth)


func _on_player_health_changed(changedType):
	label.text = str(player.currentHealth) + " / " + str(player.maxHealth)

	if changedType == "Hurt":
		var tween = create_tween()
		tween.tween_property(self, "value", player.currentHealth, 0.4)
		tween.tween_interval(0.1)
		tween.tween_property(animationBar, "value", player.currentHealth, 0.4)
	elif changedType == "Heal":
		animationBar2.modulate.a = 0.7
		var tween = create_tween()
		tween.tween_property(animationBar2, "modulate:a", 0.0, 0.7)
		tween.parallel().tween_property(self, "value", player.currentHealth, 0.4)
		await get_tree().create_timer(0.4).timeout


func _physics_process(_delta: float) -> void:
	global_position = player.global_position - Vector2(70, 50)
