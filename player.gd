extends CharacterBody2D 

const MOVE_DISTANCE = 230.0
const MOVE_DURATION = 0.1

@onready var sprite = $Sprite2D
var normal_texture = preload("res://pin.png")
var hit_texture = preload("res://bowling-ball.png")
var is_moving = false
var current_sprite = 1

func _unhandled_input(event: InputEvent) -> void:
	if is_moving:
		return

	if event.is_action_pressed("letgo_right"):
		move_step(MOVE_DISTANCE)
	elif event.is_action_pressed("letgo_left"):
		move_step(-MOVE_DISTANCE)

func move_step(distance: float) -> void:
	var border_position = position + Vector2(distance, 0)
	
	if border_position.x < -200 or border_position.x > 950:
		return
		
	is_moving = true
	var target_position = position + Vector2(distance, 0)
	
	var tween = create_tween()
	# Optional: Makes the start and end of the slide feel smoother
	tween.set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
	tween.tween_property(self, "position", target_position, MOVE_DURATION)
	
	# Reset the player once the movement finishes
	tween.finished.connect(func(): is_moving = false)
	
func hit_effect():
	sprite.texture = hit_texture
	await get_tree().create_timer(0.4).timeout
	change_sprite()

func change_sprite():
	
	if current_sprite == 1:
		$Sprite2D.texture = load("res://pin.png")
		
	if current_sprite == 2:
		$Sprite2D.texture = load("res://Lane 2.png")
	
	if current_sprite == 3:
		$Sprite2D.texture = load("res://Lane 3.png")
