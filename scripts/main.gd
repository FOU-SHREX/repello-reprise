extends Node


const PLAYER_STR_POS := Vector2i(90, 500)
const CAMERA_STR_POS := Vector2i(640, 360)
var score : int
const SCORE_MODIFIER : int = 10
var speed : float
const START_SPEED : float = 10
const MAX_SPEED : float = 25
var screen_size : Vector2i
const GROUND_WIDTH := 1296
var ground_b
var game_runnig : bool

func _ready() -> void:
	game_runnig = false
	screen_size = get_window().size
	ground_b = $Ground.duplicate()
	add_child(ground_b)
	new_game()

func new_game():
	score = 0
	$Frog.position = PLAYER_STR_POS
	$Frog.velocity = Vector2i(0, 0)
	$Camera2D.position = CAMERA_STR_POS
	$Ground.position =Vector2i(0, 0)
	ground_b.position.x = GROUND_WIDTH

func camera_move(_speed):
	$Camera2D.position.x += speed
	

func _process(_delta: float) -> void:
	if game_runnig:
		speed = START_SPEED
		$Frog.position.x += speed
		if $Frog.position.x >= 190:
			camera_move(speed)
			
		score += int(speed)
		score_update(score)
		
		var left = $Camera2D.position.x - CAMERA_STR_POS.x
		
		for ground in [$Ground, ground_b]:
			if ground.position.x + GROUND_WIDTH <= left:
				ground.position.x += GROUND_WIDTH * 2
	else:
		if Input.is_action_pressed("jump"):
			game_runnig = true

func score_update(_score):
	$Score.get_node("ScoreLabel").text = str((_score) / SCORE_MODIFIER)
