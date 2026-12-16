extends CharacterBody2D
class_name bossLemon
signal healthChanged

const LEMON = preload("res://scenes/lemon.tscn")
const SMALLBEAM = preload("res://scenes/small_beam.tscn")
const BIGBEAM = preload("res://scenes/big_beam.tscn")
const maxHealth = 1000
@onready var hurtSquare = $hurtSquare
@onready var bossDeathSFX = $bossDeathSFX
var healthBar = preload("res://scenes/boss_health_bar.tscn").instantiate()
var currentHealth = 1000
var isDead: bool = false

func _ready() -> void:
	add_child(healthBar)
	spawnAnimation()
	$bossAttackTimer.timeout.connect(onTimerTimeout)


func _physics_process(_delta: float) -> void:
	if currentHealth == 0 and not isDead:
		isDead = true
		death()

func hurt():
	if currentHealth >= 0:
		healthChanged.emit()
		hurtSquare.flash()

func onTimerTimeout() -> void:
	if not isDead:
		print("timer fired")
		var choice = randi_range(0, 2)
		
		if choice == 0:
			smallLemonRain()
		elif choice == 1:
			bigLemonRain()
		elif choice == 2:
			giantLemon()


func smallLemonRain():
	if not isDead:
		var timer = $smallLemonRainTimer
		var lemonPosy = (-160)
		for i in range(10):
			var lemonPosx = randf_range(160, 900)
			var lemonPos = Vector2(lemonPosx, lemonPosy)
			var beamPos = lemonPos + Vector2(0, 100) - Vector2(60, 0)
			var lemon = LEMON.instantiate()
			var beam = SMALLBEAM.instantiate()
			lemon.global_position = lemonPos
			lemon.scale = Vector2(2.5, 2.5)
			get_tree().current_scene.add_child(beam)
			beam.top_level = true
			beam.global_position = beamPos
			get_tree().current_scene.add_child(lemon)
			timer.start()
			await timer.timeout

func bigLemonRain():
	if not isDead:
		var timer = $bigLemonRainTimer
		var lemonPosy = (-160)
		for i in range(5):
			var lemonPosx = randf_range(160, 900)
			var lemonPos = Vector2(lemonPosx, lemonPosy)
			var beamPos = lemonPos + Vector2(0, 100) - Vector2(60, 0)
			var lemon = LEMON.instantiate()
			var beam = BIGBEAM.instantiate()
			lemon.global_position = lemonPos
			get_tree().current_scene.add_child(beam)
			beam.top_level = true
			beam.global_position = beamPos
			get_tree().current_scene.add_child(lemon)
			timer.start()
			await timer.timeout

func giantLemon():
	if not isDead:
		var lemonPos = Vector2(580, -300)
		var beamPos = Vector2(200, -96)
		var lemon = LEMON.instantiate()
		var beam = BIGBEAM.instantiate()
		get_tree().current_scene.add_child(beam)
		beam.top_level = true
		beam.global_position = beamPos
		beam.scale = Vector2(5.0, 5.0)
		get_tree().current_scene.add_child(lemon)
		lemon.global_position = lemonPos
		lemon.scale = Vector2(15.0, 15.0)

func death():
	bossDeathSFX.play()
	var tween = create_tween()
	tween.tween_property(self, "scale", Vector2(1.2, 1.2), 0.2)
	tween.tween_property(self, "scale", Vector2(0, 0), 0.5)
	await bossDeathSFX.finished
	tween.tween_callback(queue_free)


func spawnAnimation():
	var tween = create_tween()
	tween.tween_property(self, "scale", Vector2(1.2, 1.2), 0.5)
	tween.tween_property(self, "scale", Vector2(1, 1), 0.5)
