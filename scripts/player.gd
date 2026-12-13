extends CharacterBody2D


@onready var anim = get_node ("Sprite2D/AnimatedSprite2D")


func _ready():
	anim.play("run")
	$VisibleOnScreenNotifier2D.screen_exited.connect(_on_screen_exited)

func _on_screen_exited():
		GameMenager.final_score = notes_collected
		get_tree().change_scene_to_file("res://scenes/results.tscn")

@onready var notes_label : Label = $"../CanvasLayer/NotesLabel"

const SPEED = 300.0
const JUMP_VELOCITY = -250.0

var notes_collected = 0

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_up") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		anim.play("jump")
	
	move_and_slide()
	notes_label.text="Zebrane nuty: " + str(notes_collected) 
	
func _input(event : InputEvent):
	if(event.is_action_pressed("ui_down") and is_on_floor()):
		position.y+=1
		anim.play("down")
	else:
		anim.play("run")

func add_point():
	notes_collected += 1
	GameMenager.final_score = notes_collected

	
