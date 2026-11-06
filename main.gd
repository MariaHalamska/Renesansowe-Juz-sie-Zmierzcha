extends Node2D
@onready var timer = $Timer
@onready var player = $player
# Called when the node enters the scene tree for the first time.
func _ready():
	timer.timeout.connect(_on_game_timer_timeout)

func _on_game_timer_timeout():
	#set Wait Time to 104 s
	GameMenager.final_score = player.notes_collected
	get_tree().change_scene_to_file("res://results.tscn")
