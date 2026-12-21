extends CharacterBody2D
class_name Player
signal healthChanged(changedType: String)

const SPEED = 300.0
@onready var floppaSound = $bulletSFX
@onready var hurtSFX = $hurtSFX
@onready var gunCooldown1 = $gunCooldown
@onready var gunCooldown2 = $gunCooldown2
@onready var gunCooldown3 = $gunCooldown3
@onready var camera = $"../camShake"
@onready var shield = $shield
var bullet = preload("res://scenes/bullet.tscn")
var currentHealth = CurrentGameStatus.playerHP
var maxHealth = 100
var shieldOn: bool = false


func _physics_process(_delta: float) -> void:
	processMovement()
	move_and_slide()
	
	if Input.is_action_pressed("shoot"):
		if CurrentGameStatus.currentGun == 1:
			if gunCooldown1.is_stopped():
				shootBullet1()
				gunCooldown1.start()
		elif CurrentGameStatus.currentGun == 2:
			if gunCooldown2.is_stopped():
				shootBullet2()
				gunCooldown2.start()
		elif CurrentGameStatus.currentGun == 3:
			if gunCooldown3.is_stopped():
				shootBullet3()
				gunCooldown3.start()


func processMovement() -> void:
	var direction := Input.get_vector("left", "right", "up","down")
	
	velocity = direction * SPEED
	

func shootBullet1():
	var currentBoss = get_tree().get_first_node_in_group("boss")
	floppaSound.play()
	if currentBoss:
		var newBullet = bullet.instantiate()
		newBullet.global_position = global_position
		newBullet.direction = global_position.direction_to(currentBoss.global_position)
		get_tree().current_scene.add_child(newBullet)

func shootBullet2():
	var currentBoss = get_tree().get_first_node_in_group("boss")
	floppaSound.play()
	if currentBoss:
		for i in range(3):
			if i == 0:
				var newBullet = bullet.instantiate()
				newBullet.global_position = global_position
				newBullet.direction = global_position.direction_to(currentBoss.global_position).rotated(-0.25)
				get_tree().current_scene.add_child(newBullet)
			elif i == 1:
				var newBullet = bullet.instantiate()
				newBullet.global_position = global_position
				newBullet.direction = global_position.direction_to(currentBoss.global_position)
				get_tree().current_scene.add_child(newBullet)
			elif i == 2:
				var newBullet = bullet.instantiate()
				newBullet.global_position = global_position
				newBullet.direction = global_position.direction_to(currentBoss.global_position).rotated(0.25)
				get_tree().current_scene.add_child(newBullet)


func shootBullet3():
	var currentBoss = get_tree().get_first_node_in_group("boss")
	floppaSound.play()
	if currentBoss:
		var newBullet = bullet.instantiate()
		newBullet.global_position = global_position
		newBullet.direction = global_position.direction_to(currentBoss.global_position)
		get_tree().current_scene.add_child(newBullet)


func hurt():
	hurtSFX.play()
	CurrentGameStatus.playerHP = currentHealth
	if shield.visible ==  false:
		healthChanged.emit("Hurt")

	if ScreenShakeToggle.toggle == 0:
		camera.start_shake(5.0)


func _on_items_input_manager_apple_heal() -> void:
	Itemssetter.apples -= 1
	currentHealth += 10
	healthChanged.emit("Heal")


func _on_items_input_manager_burrito_shield() -> void:
	Itemssetter.burritos -= 1
	shieldOn = true
	shield.trigger()
