extends Node

var score = 0
var multiplier = 1
var level = 1
var level_score = 4
var bigarea_scene = preload("res://lane_area.tscn")
var bigarea_gold_scene = preload("res://lane_area_gold.tscn")

const MOVE_DISTANCE = 230.0

@onready var player = get_node("Player")
var center_x: float

func _ready():
	center_x = player.global_position.x

	$Player.hide()
	$Timer.stop()

	$StartScreen.show()
	$Level1.hide()
	$Level2.hide()
	$EndScreen.hide()
	
		
func _on_start_button_pressed():
	$StartScreen.hide()
	$Player.show()
	$Timer.start()

func _on_level1_button_pressed():
	$Level1.hide()
	$Player.show()
	$Timer.start()

func _on_level2_button_pressed():
	$Level2.hide()
	$Player.show()
	$Timer.start()

func _on_timer_timeout() -> void:
	var superimportant = bigarea_scene.instantiate()

	var lane = randi_range(-2, 2)
	var spawn_x = center_x + 150 + (lane * MOVE_DISTANCE) 

	add_child(superimportant)

	superimportant.global_position = Vector2(spawn_x, 850)
	
	if level >= 2:
		var new_ball = bigarea_gold_scene.instantiate()
		add_child(new_ball)
		new_ball.global_position = Vector2(spawn_x + MOVE_DISTANCE, 850)

func update_score(_points: int = 1):
	score += _points
	$Score.text = "Score: " + str(score)
	
	if score >= 20:
		game_over()
		return
		
	if score >= level_score:
		$Timer.stop()

		if level == 1:
			$Level1.show()

		elif level == 2:
			$Level2.show()
			

func _on_level_button_pressed() -> void:
	level += 1
	level_score += 4 + multiplier
	multiplier += 2
	
	$Player.current_sprite = level
	$Player.change_sprite()
	
	$AudioStreamPlayer.play()
	$Level1.hide()
	$Player.show()
	$Timer.start()
	


func _on_level_2_button_pressed() -> void:
	level += 1
	level_score += 4 + multiplier
	multiplier += 2
	
	$Player.current_sprite = level
	$Player.change_sprite()
	
	$Level2.hide()
	$Player.show()
	$Timer.start()

func game_over():
	$Timer.stop()
	$Player.hide()
	get_tree().call_group("normalball", "queue_free")
	get_tree().call_group("goldball", "queue_free")
	$EndScreen.show()
	$AudioStreamPlayer.stop()

func _on_quit_button_pressed() -> void:
	get_tree().quit()


func _on_restart_button_pressed() -> void:
	get_tree().reload_current_scene()

func _on_mid_restart_pressed() -> void:
	get_tree().reload_current_scene()
