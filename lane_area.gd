extends Area2D

var speed = 200.0
@onready var main_scene = get_parent()

func _process(delta: float) -> void:
	position.y -= speed * delta
	if global_position.y < -770:
		queue_free()

func _on_body_entered(body: Node2D) -> void:

	if body.has_method("hit_effect"):
		body.hit_effect()

	get_parent().update_score()
	queue_free()
