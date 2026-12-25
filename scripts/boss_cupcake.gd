extends CharacterBody2D
class_name bossCupcake
signal healthChanged

const DUMBELL = preload("res://scenes/dumbell.tscn")
const FIST = preload("res://scenes/fist.tscn")
const maxHealth = 2000
@onready var hurtSquare = $hurtSquare
@onready var bossDeathSFX = $bossDeathSFX
@onready var bossHurtSFX = $bossHurtSFX
@onready var beamRush = $warningBeamRush
@onready var beamDumbell = $warningBeamDumbell
@onready var camera = $"../camShake"
var healthBar = preload("res://scenes/boss_health_bar.tscn").instantiate()
var gold = preload("res://scenes/gold_anim.tscn")
var currentHealth = CurrentGameStatus.bossCupcakeHP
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
		bossHurtSFX.play()
		CurrentGameStatus.bossCupcakeHP = currentHealth

func onTimerTimeout() -> void:
	if not isDead:
		print("timer fired")
		var choice = randi_range(0, 5)
		
		if choice == 0:
			dumbellDrop1()
		elif choice == 1:
			dumbellDrop2()
		elif choice == 2:
			rush()
		elif choice == 3:
			fistLeft()
		elif choice == 4:
			fistRight()
		elif choice == 5:
			fistMiddle()

func dumbellDrop1():
	var tween = create_tween()
	var dumbell_spawn_pos = global_position - Vector2(250, 350)
	var beam_spawn_pos = dumbell_spawn_pos + Vector2(0, 500)
	var dumbell = DUMBELL.instantiate()
	var beam = $warningBeamDumbell


	tween.tween_property(self, "global_position:y", -104.0, 0.4)
	await get_tree().create_timer(1.0).timeout


	beam.top_level = true
	beam.global_position = beam_spawn_pos
	beam.beamAnimation()
	await get_tree().create_timer(0.3).timeout
	get_tree().current_scene.add_child(dumbell)
	dumbell.global_position = dumbell_spawn_pos
	
	await get_tree().create_timer(2.5).timeout
	tween = create_tween()
	tween.tween_property(self, "global_position:y", 184, 0.4)

func dumbellDrop2():
	var tween = create_tween()
	var dumbell_spawn_pos = global_position + Vector2(250, 0) - Vector2(0, 350)
	var beam_spawn_pos = dumbell_spawn_pos + Vector2(0, 500)
	var dumbell = DUMBELL.instantiate()
	var beam = $warningBeamDumbell


	tween.tween_property(self, "global_position:y", -104.0, 0.4)
	await get_tree().create_timer(1.0).timeout


	beam.top_level = true
	beam.global_position = beam_spawn_pos
	beam.beamAnimation()
	await get_tree().create_timer(0.3).timeout
	get_tree().current_scene.add_child(dumbell)
	dumbell.global_position = dumbell_spawn_pos
	
	await get_tree().create_timer(2.5).timeout
	tween = create_tween()
	tween.tween_property(self, "global_position:y", 184, 0.4)

func rush():
	var tween = create_tween()
	var beam = $warningBeamRush
	var beamSpawnPos = Vector2(590.0, 520.0)
	var movementTimer = $bossMovementTimer

	beam.top_level = true
	beam.global_position = beamSpawnPos
	beam.beamAnimation()

	tween.tween_property(self, "global_position:x", -424, 0.6)
	movementTimer.start()
	await get_tree().create_timer(1.0).timeout
	global_position = Vector2(1300.0, 520.0)
	tween = create_tween()
	tween.tween_property(self, "global_position:x", -424, 0.6)
	await get_tree().create_timer(1.0).timeout
	global_position = Vector2(1300.0, 184.0)
	tween = create_tween()
	tween.tween_property(self, "global_position:x", 576, 0.6)

func fistLeft():
	var tween = create_tween()
	var fist = FIST.instantiate()

	tween.tween_property(self, "position:x", position.x - 250, 0.4)
	await get_tree().create_timer(0.5).timeout
	fist.global_position = Vector2(position.x, position.y + 50.0)
	get_tree().current_scene.add_child(fist)

	await get_tree().create_timer(1.0).timeout
	tween = create_tween()
	tween.tween_property(self, "position:x", position.x + 250, 0.4)

func fistRight():
	var tween = create_tween()
	var fist = FIST.instantiate()

	tween.tween_property(self, "position:x", position.x + 250, 0.4)
	await get_tree().create_timer(0.5).timeout
	fist.global_position = Vector2(position.x, position.y + 50.0)
	get_tree().current_scene.add_child(fist)

	await get_tree().create_timer(1.0).timeout
	tween = create_tween()
	tween.tween_property(self, "position:x", position.x - 250, 0.4)

func fistMiddle():
	var fist = FIST.instantiate()

	await get_tree().create_timer(0.5).timeout
	fist.global_position = Vector2(position.x, position.y + 50.0)
	get_tree().current_scene.add_child(fist)

func death():
	Gold.goldExpected = Gold.gold + 20
	CurrentGameStatus.currentBoss = 4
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
		await get_tree().create_timer(0.1, false).timeout
	await get_tree().create_timer(0.5).timeout
	tween = create_tween()
	tween.tween_property(goldStatusHUD, "modulate:a", 0.0, 0.2)

	await get_tree().create_timer(1.0).timeout
	var endingText = $"../Panel"
	endingText.modulate.a = 0.0
	tween = create_tween()
	tween.tween_property(endingText, "modulate:a", 1.0, 0.4)
	await get_tree().create_timer(0.4).timeout
	queue_free()

func spawnAnimation():
	if currentHealth != 0:
		var tween = create_tween()
		tween.tween_property(self, "scale", Vector2(1.2, 1.2), 0.5)
		tween.tween_property(self, "scale", Vector2(1, 1), 0.5)
