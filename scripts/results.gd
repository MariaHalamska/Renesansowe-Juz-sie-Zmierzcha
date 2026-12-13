extends Node2D

@onready var score_label = $ScoreLabel

func _ready():
	score_label.text = "Zebrane nuty: " + str(GameMenager.final_score)


func _on_button_pressed() -> void:
	GameMenager.final_score = 0
	get_tree().change_scene_to_file("res://scenes/main.tscn")


func _on_quit_button_pressed() -> void:
	get_tree().quit()
