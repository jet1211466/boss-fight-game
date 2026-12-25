extends Node2D
@onready var boss1 = preload("res://scenes/bossGrumbleton.tscn")
@onready var boss2 = preload("res://scenes/bossLemon.tscn")
@onready var boss3 = preload("res://scenes/bossCupcake.tscn")
var doneCollectingCoin: bool

func _ready() -> void:
	if CurrentGameStatus.currentBoss == 1:
		var boss1_instance = boss1.instantiate()
		boss1_instance.global_position = Vector2(576.0, 184.0)
		add_child(boss1_instance)
	elif CurrentGameStatus.currentBoss == 2:
		var boss2_instance = boss2.instantiate()
		boss2_instance.global_position = Vector2(576.0, 184.0)
		add_child(boss2_instance)
	elif CurrentGameStatus.currentBoss == 3:
		var boss3_instance = boss3.instantiate()
		boss3_instance.global_position = Vector2(576.0, 184.0)
		add_child(boss3_instance)
	elif CurrentGameStatus.currentBoss > 3:
		var endingText = $"Panel"
		var tween = create_tween()
		endingText.modulate.a = 0.0
		tween.tween_property(endingText, "modulate:a", 1.0, 0.4)
