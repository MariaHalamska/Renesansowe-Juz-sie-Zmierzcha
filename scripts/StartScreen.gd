extends Node2D

#w dół
const SCREEN_OFFSET := 720.0
#w bok
#const SCREEN_OFFSET := 1280.0
const DURATION := 0.6
const SWIPE_MIN_DISTANCE := 80.0

var swipe_start := Vector2.ZERO
var swiping := false

@onready var camera: Camera2D = $Camera2D
@onready var arrow_down: TextureButton = $ArrowDown
@onready var arrow_up: TextureButton = $ArrowUp

#w dół
@onready var start_y: float = camera.position.y
#w bok
#@onready var start_x: float = camera.position.x

var on_info := false
var tween: Tween

func _ready() -> void:
	arrow_down.pressed.connect(go_to_info)
	arrow_up.pressed.connect(go_to_main)


	# żeby spacja/enter nie klikały strzałki po kliknięciu myszką
	arrow_down.focus_mode = Control.FOCUS_NONE
	arrow_up.focus_mode = Control.FOCUS_NONE

func _on_quit_button_pressed() -> void:
	get_tree().quit()

func _on_play_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main.tscn")

#w dół
func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_down"):
		go_to_info()
		get_viewport().set_input_as_handled()
	elif event.is_action_pressed("ui_up"):
		go_to_main()
		get_viewport().set_input_as_handled()
	elif event is InputEventScreenTouch:
		if event.pressed:
			swipe_start = event.position
			swiping = true
		elif swiping:
			swiping = false
			_check_swipe(event.position)
			
func _check_swipe(swipe_end: Vector2) -> void:
	var delta: Vector2 = swipe_end - swipe_start
	# ignoruj krótkie dotknięcia i ruchy bardziej poziome niż pionowe
	if abs(delta.y) < SWIPE_MIN_DISTANCE or abs(delta.y) < abs(delta.x):
		return
	if delta.y < 0:
		go_to_info()   # palec w górę = strona przesuwa się w górę, wjeżdża dolny ekran
	else:
		go_to_main()   # palec w dół = wracamy na górny ekran
#w bok
#func _input(event: InputEvent) -> void:
	#if event.is_action_pressed("ui_right"):
		#go_to_info()
		#get_viewport().set_input_as_handled()
	#elif event.is_action_pressed("ui_left"):
		#go_to_main()
		#get_viewport().set_input_as_handled()

func go_to_info() -> void:
	if on_info:
		return
	on_info = true
	#w dół
	_move_camera(start_y + SCREEN_OFFSET)
	#w bok
	#_move_camera(start_x + SCREEN_OFFSET)

func go_to_main() -> void:
	if not on_info:
		return
	on_info = false
	#w dół
	_move_camera(start_y)
	#w bok
	#_move_camera(start_x)

#w dół
func _move_camera(target_y: float) -> void:
	if tween and tween.is_running():
		tween.kill()
	tween = create_tween()
	tween.tween_property(camera, "position:y", target_y, DURATION) \
		.set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
#w bok
#func _move_camera(target_x: float) -> void:
	#if tween and tween.is_running():
		#tween.kill()
	#tween = create_tween()
	#tween.tween_property(camera, "position:x", target_x, DURATION) \
		#.set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
