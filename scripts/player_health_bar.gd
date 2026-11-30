extends ProgressBar
@onready var player = $"../player"
@onready var animationBar = $animationBar
@onready var label = $Label

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	max_value = player.currentHealth
	value = player.currentHealth
	animationBar.max_value = player.currentHealth
	animationBar.value = player.currentHealth
	
	label.text = str(player.currentHealth) + " / 100"
	player.healthChanged.connect(_on_player_health_changed)
	
func _on_player_health_changed():
	label.text = str(player.currentHealth) + " / 100"
	value = player.currentHealth
	
	var tween = create_tween()
	tween.tween_interval(0.2)
	tween.tween_property(animationBar, "value", player.currentHealth, 0.4)
	
	
	
func _physics_process(delta: float) -> void:
	global_position = player.global_position - Vector2(70, 50)
