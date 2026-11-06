extends Node2D

@onready var anim = get_node ("AnimatedSprite2D")


const SPEED = 200.0

func _process(delta):
	position.x -= SPEED * delta

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name == "player":
		anim.play("collected")
		body.add_point()

func _on_animated_sprite_2d_animation_finished() -> void:
	if anim.animation == "collected":
		queue_free()
