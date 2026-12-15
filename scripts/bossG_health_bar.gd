extends ProgressBar
@onready var Boss: Node2D = get_parent()
@onready var label = $Label
@onready var animationBar = $animationBar

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	max_value = Boss.currentHealth
	value = Boss.currentHealth
	animationBar.max_value = Boss.currentHealth
	animationBar.value = Boss.currentHealth
	
	label.text = str(Boss.currentHealth) + " / " + str(Boss.maxHealth)
	Boss.healthChanged.connect(_on_boss_health_changed)
	
func _on_boss_health_changed():
	label.text = str(Boss.currentHealth) + " / " + str(Boss.maxHealth)
	
	var tween = create_tween()
	tween.tween_property(self, "value", Boss.currentHealth, 0.4)
	tween.tween_interval(0.1)
	tween.tween_property(animationBar, "value", Boss.currentHealth, 0.4)
	
	
func _physics_process(delta: float) -> void:
	global_position = Boss.global_position - Vector2(260, 160)
	if Boss.currentHealth == 0:
		queue_free()
