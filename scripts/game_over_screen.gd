extends Control
@onready var score_label: Label = $Panel/ScoreLabel
@onready var high_score_label: Label = $Panel/HighScoreLabel

func init_screen(score: int, high_score: int) -> void:
	
