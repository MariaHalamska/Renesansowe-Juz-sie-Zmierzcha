extends Node

var final_score: int = 0

func _ready():
	process_mode = Node.PROCESS_MODE_ALWAYS  # żeby działał także podczas pauzy

func _notification(what):
	match what:
		NOTIFICATION_APPLICATION_FOCUS_OUT, NOTIFICATION_WM_WINDOW_FOCUS_OUT:
			get_tree().paused = true
		NOTIFICATION_APPLICATION_FOCUS_IN, NOTIFICATION_WM_WINDOW_FOCUS_IN:
			get_tree().paused = false
