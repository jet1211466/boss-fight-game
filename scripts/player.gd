extends CharacterBody2D
class_name Player
signal healthChanged

const SPEED = 300.0
@onready var boss = $"../bossGrumbleton"
@onready var floppaSound = $bulletSFX
@onready var gunCooldown = $gunCooldown
@onready var camera = $"../camShake"
var bullet = preload("res://scenes/bullet.tscn")
var currentHealth = 100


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
	floppaSound.play()
	var newBullet = bullet.instantiate()
	newBullet.global_position = global_position
	newBullet.direction = global_position.direction_to(boss.global_position)
	get_tree().current_scene.add_child(newBullet)
	
	
func hurt():
	healthChanged.emit()


	if ScreenShakeToggle.toggle == 0:
		camera.start_shake(5.0)
