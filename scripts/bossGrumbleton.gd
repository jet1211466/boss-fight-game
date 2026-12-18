extends CharacterBody2D
class_name bossGrumbleton
signal healthChanged

const BLADE = preload("res://scenes/blade.tscn")
const LEMON = preload("res://scenes/bossLemon.tscn")
const maxHealth = 500
var healthBar = preload("res://scenes/boss_health_bar.tscn").instantiate()
var gold = preload("res://scenes/gold_anim.tscn")
@onready var hurtSquare = $hurtSquare
@onready var bossDeathSFX = $bossDeathSFX
@onready var bossHurtSFX = $bossHurtSFX
@onready var camera = $"../camShake"
@onready var bossfight: Node2D = get_parent()
var currentHealth = CurrentBoss.bossGrumbletonHP
var isDead: bool = false

func _ready() -> void:
		add_child(healthBar)
		spawnAnimation()
		$bossAttackTimer.timeout.connect(onTimerTimeout)


func _physics_process(_delta: float) -> void:
	move_and_slide()
	if currentHealth == 0 and not isDead:
		isDead = true
		death()

func hurt():
	if currentHealth >= 0:
		healthChanged.emit()
		hurtSquare.flash()
		bossHurtSFX.play()
		CurrentBoss.bossGrumbletonHP = currentHealth

func onTimerTimeout() -> void:
	if not isDead:
		print("timer fired")
		var choice = randi_range(0, 4)
		
		if choice == 0:
			leftBlade()
		elif choice == 1:
			rightBlade()
		elif choice == 2:
			middleBlade()
		elif choice == 3:
			bladeRain()
		elif choice == 4:
			rest()
		


func leftBlade():
	if not isDead:
		print("left blade")
		var tween = create_tween()
		var blade_spawn_pos = global_position - Vector2(250, 350)
		var beam_spawn_pos = blade_spawn_pos + Vector2(0, 500)
		var blade = BLADE.instantiate()
		var beam = $warningBeam
		var movementTimer = $bossMovementTimer
	

		tween.tween_property(self, "position:x", 826, 0.4)
		movementTimer.start()
		get_tree().current_scene.add_child(blade)
		blade.global_position = blade_spawn_pos

		beam.top_level = true
		beam.global_position = beam_spawn_pos
		beam.beamAnimation()
		
		await movementTimer.timeout
		tween = create_tween()
		tween.tween_property(self, "position:x", 576, 0.4)
	
func rightBlade():
	if not isDead:
		print("right blade")
		var tween = create_tween()
		var blade_spawn_pos = global_position + Vector2(250, 0) - Vector2(0, 350)
		var beam_spawn_pos = blade_spawn_pos + Vector2(0, 500)
		var blade = BLADE.instantiate()
		var beam = $warningBeam
		var movementTimer = $bossMovementTimer
		

		tween.tween_property(self, "position:x", 250, 0.4)
		movementTimer.start()
		
		get_tree().current_scene.add_child(blade)
		blade.global_position = blade_spawn_pos

		beam.top_level = true
		beam.global_position = beam_spawn_pos
		beam.beamAnimation()
		
		await movementTimer.timeout
		tween = create_tween()
		tween.tween_property(self, "position:x", 576, 0.4)
	
func middleBlade():
	if not isDead:
		print("middle blade")
		var tween = create_tween()
		var left_or_right = randi_range(0, 1)
		var blade_spawn_pos = global_position - Vector2(0, 350)
		var beam_spawn_pos = blade_spawn_pos + Vector2(0, 500)
		var blade = BLADE.instantiate()
		var beam = $warningBeam
		var movementTimer = $bossMovementTimer

		get_tree().current_scene.add_child(blade)
		blade.global_position = blade_spawn_pos

		beam.top_level = true
		beam.global_position = beam_spawn_pos
		beam.beamAnimation()

		if left_or_right == 0:
			tween.tween_property(self, "position:x", 250, 0.4)
			movementTimer.start()
			await movementTimer.timeout
			tween = create_tween()
			tween.tween_property(self, "position:x", 576, 0.4)
		elif left_or_right == 1:
			tween.tween_property(self, "position:x", 826, 0.4)
			movementTimer.start()
			await movementTimer.timeout
			tween = create_tween()
			tween.tween_property(self, "position:x", 576, 0.4)
		



func bladeRain():
	if not isDead:
		print("blade rain")
		var beam = $warningBeam
		var bladesPos = [Vector2(160, -160), Vector2(640, -160), Vector2(1000, -160)]
		var bladeRainTimer = $bladeRainTimer
		for i in range(2):
			for pos in bladesPos:
				var beamPos = pos + Vector2(0, 500)
				var blade = BLADE.instantiate()
				blade.position.x = pos.x + (i * 200)
				blade.position.y = pos.y
				beam.top_level = true
				beam.global_position = beamPos
				beam.beamAnimation()
				get_tree().current_scene.add_child(blade)
				bladeRainTimer.start()
				await bladeRainTimer.timeout




func rest():
	if not isDead:
		print("rest")
		if global_position == Vector2(576.0, 184.0):
			pass
		else:
			var tween = create_tween()
			tween.tween_property(self, "position", Vector2(576.0, 184.0), 0.5)



func death():
	bossfight.doneCollectingCoin = false
	Gold.goldOrigin = 20
	if ScreenShakeToggle.toggle == 0:
		camera.start_shake(6.0)
	bossDeathSFX.play()
	var tween = create_tween()
	tween.tween_property(self, "scale", Vector2(1.2, 1.2), 0.2)
	tween.tween_property(self, "scale", Vector2(0, 0), 0.5)
	await bossDeathSFX.finished
	visible = false

	var goldStatusHUD = $"../goldStatusHUD"
	goldStatusHUD.visible = true
	tween = create_tween()
	tween.tween_property(goldStatusHUD, "modulate:a", 1.0, 0.2)
	for i in range(20):
		var goldInstance = gold.instantiate()
		goldInstance.position = Vector2(randf_range(200.0, 800.0), position.y)
		get_tree().current_scene.add_child(goldInstance)
		print("gold ran")
		await get_tree().create_timer(0.1).timeout
	bossfight.doneCollectingCoin = true
	await get_tree().create_timer(0.5).timeout
	tween = create_tween()
	tween.tween_property(goldStatusHUD, "modulate:a", 0.0, 0.2)
	tween.tween_callback(queue_free)

	var lemon = LEMON.instantiate()
	get_tree().current_scene.add_child(lemon)
	lemon.global_position = Vector2(576.0, 184.0)

	CurrentBoss.currentBoss = 2

	await get_tree().create_timer(1.0).timeout
	queue_free()

func spawnAnimation():
	var tween = create_tween()
	tween.tween_property(self, "scale", Vector2(1.2, 1.2), 0.5)
	tween.tween_property(self, "scale", Vector2(1, 1), 0.5)
