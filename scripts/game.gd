extends Node2D

@onready var obstacle_spwaner: Node2D = $ObstacleSpwaner
@onready var ground: StaticBody2D = $Ground
@onready var hud: CanvasLayer = $HUD

var score := 0

func _ready() -> void:
	hud.set_score(score)

func _on_player_game_started() -> void:
	print("Game Started!")
	obstacle_spwaner.start()
	hud.hide_start_message()


func _on_player_dead() -> void:
	print("player dead...")
	obstacle_spwaner.stop()
	ground.animation_player.pause()
	get_tree().call_group("obstacles","stop")


func _on_player_scored() -> void:
	score += 1
	print("score: %s" % score)
	hud.set_score(score)
