extends Node2D

@onready var anim = get_node ("AnimatedSprite2D")
@onready var notifier: VisibleOnScreenNotifier2D=$AnimatedSprite2D/VisibleOnScreenNotifier2D

const SPEED = 240.0

func _process(delta):
	position.x -= SPEED * delta

func _ready():
	anim.stop()

func _on_visible_on_screen_notifier_2d_screen_entered() -> void:
	anim.play("default")
