extends Node2D

@onready var obstacle_spwaner: Node2D = $ObstacleSpwaner


func _on_player_game_started() -> void:
	print("Game Started!")
	obstacle_spwaner.start()
