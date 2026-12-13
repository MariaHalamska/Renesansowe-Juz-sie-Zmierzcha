extends Node2D

func _on_quit_button_pressed() -> void:
	get_tree().quit()


func _on_play_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main.tscn")
#w dół
const SCREEN_OFFSET := 720.0

#w bok
#const SCREEN_OFFSET := 1280.0
const DURATION := 0.6

@onready var camera: Camera2D = $Camera2D
#w dół
@onready var start_y: float = camera.position.y

#w bok
#@onready var start_x: float = camera.position.x

var on_info := false
#w dół
func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_down") and not on_info:
		on_info = true
		_move_camera(start_y + SCREEN_OFFSET)
	elif event.is_action_pressed("ui_up") and on_info:
		on_info = false
		_move_camera(start_y)
# w bok
#func _input(event: InputEvent) -> void:
	#if event.is_action_pressed("ui_right") and not on_info:
		#on_info = true
		#_move_camera(start_x + SCREEN_OFFSET)
	#elif event.is_action_pressed("ui_left") and on_info:
		#on_info = false
		#_move_camera(start_x)

# w dół
func _move_camera(target_y: float) -> void:
	var tween: Tween = create_tween()
	tween.tween_property(camera, "position:y", target_y, DURATION) \
		.set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
		
#func _move_camera(target_x: float) -> void:
	#var tween: Tween = create_tween()
	#tween.tween_property(camera, "position:x", target_x, DURATION) \
		#.set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
