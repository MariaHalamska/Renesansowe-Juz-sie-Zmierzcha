extends CharacterBody2D

@onready var anim = get_node("Sprite2D/AnimatedSprite2D")
@onready var notes_label: Label = get_node_or_null("../CanvasLayer/NotesLabel")

@export var menu_mode := false

const JUMP_VELOCITY = -250.0
const SWIPE_MIN_DISTANCE := 50.0
const PLATFORM_LAYER := 2
const DROP_TIME := 0.1

var notes_collected = 0
var swipe_start := Vector2.ZERO
var swipe_done := false
var dropping := false

func _ready():
	if menu_mode:
		anim.play("jump")
		return
	anim.animation_finished.connect(func(): anim.play("run"))
	anim.play("run")
	$VisibleOnScreenNotifier2D.screen_exited.connect(_on_screen_exited)

func _on_screen_exited():
	GameMenager.final_score = notes_collected
	get_tree().change_scene_to_file("res://scenes/results.tscn")

func _physics_process(delta: float) -> void:
	if menu_mode:
		return
	if not is_on_floor():
		velocity += get_gravity() * delta
	if Input.is_action_just_pressed("ui_up"):
		jump()
	move_and_slide()
	if notes_label:
		notes_label.text = "Zebrane nuty: " + str(notes_collected)

func _input(event: InputEvent):
	if menu_mode:
		return
	if event.is_action_pressed("ui_down"):
		drop_down()
	elif event is InputEventScreenTouch and event.pressed:
		swipe_start = event.position
		swipe_done = false
	elif event is InputEventScreenDrag and not swipe_done:
		var d: Vector2 = event.position - swipe_start
		if abs(d.y) > SWIPE_MIN_DISTANCE and abs(d.y) > abs(d.x):
			swipe_done = true
			if d.y < 0:
				jump()
			else:
				drop_down()

func jump() -> void:
	if is_on_floor():
		velocity.y = JUMP_VELOCITY
		anim.play("jump")

func drop_down() -> void:
	if not is_on_floor() or dropping:
		return
	dropping = true
	anim.play("down")
	set_collision_mask_value(PLATFORM_LAYER, false)
	position.y += 2
	await get_tree().create_timer(DROP_TIME).timeout
	set_collision_mask_value(PLATFORM_LAYER, true)
	dropping = false

func add_point():
	notes_collected += 1
	GameMenager.final_score = notes_collected
