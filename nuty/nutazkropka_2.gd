extends Node2D

@export var dzwiek: AudioStream
@export_range(-40.0, 6.0, 0.5) var volume_db: float = 0.0
var dlugosc:=1.36
var collected := false

@onready var anim = get_node ("AnimatedSprite2D")
@onready var notifier: VisibleOnScreenNotifier2D=$AnimatedSprite2D/VisibleOnScreenNotifier2D

const SPEED = 240.0

func _process(delta):
	position.x -= SPEED * delta

func _ready():
	anim.stop()
	$AudioStreamPlayer2D.stream = dzwiek
	$AudioStreamPlayer2D.volume_db = volume_db
	
func _on_area_2d_body_entered(body: Node2D) -> void:
	if collected or body.name != "player":
		return
		collected = true
		$Area2D/CollisionShape2D.set_deferred("disabled", true)
			
	if collected or body.name != "player":
		return
	collected = true
	$Area2D/CollisionShape2D.set_deferred("disabled", true)
	
	if body.name == "player":
		anim.play("collected")
		body.add_point()
		$AudioStreamPlayer2D.play()

		var start_lin = db_to_linear(volume_db)
		var tween = create_tween()
		tween.tween_method(
			func(v): $AudioStreamPlayer2D.volume_db = linear_to_db(v),
			start_lin, 0.001, dlugosc)
		await tween.finished
		queue_free()

func _on_animated_sprite_2d_animation_finished() -> void:
	if anim.animation == "collected":
		anim.hide() 


func _on_visible_on_screen_notifier_2d_screen_entered() -> void:
	anim.play("default")
