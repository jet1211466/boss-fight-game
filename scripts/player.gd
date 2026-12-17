extends CharacterBody2D
class_name Player
signal healthChanged(changedType: String)

const SPEED = 300.0
@onready var floppaSound = $bulletSFX
@onready var hurtSFX = $hurtSFX
@onready var gunCooldown = $gunCooldown
@onready var camera = $"../camShake"
@onready var shield = $shield
var bullet = preload("res://scenes/bullet.tscn")
var currentHealth = 100
var shieldOn: bool = false


func _physics_process(_delta: float) -> void:
	processMovement()
	move_and_slide()
	
	if Input.is_action_pressed("shoot") and gunCooldown.is_stopped():
		shootBullet()
		gunCooldown.start()


func processMovement() -> void:
	var direction := Input.get_vector("left", "right", "up","down")
	
	velocity = direction * SPEED
	

func shootBullet():
	var currentBoss = get_tree().get_first_node_in_group("boss")
	floppaSound.play()
	if currentBoss:
		var newBullet = bullet.instantiate()
		newBullet.global_position = global_position
		newBullet.direction = global_position.direction_to(currentBoss.global_position)
		get_tree().current_scene.add_child(newBullet)


func hurt():
	hurtSFX.play()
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
