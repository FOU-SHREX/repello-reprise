extends Node


const PLAYER_STR_POS := Vector2i(90, 500)
const CAMERA_STR_POS := Vector2i(640, 360)

var speed : float
const START_SPEED : float = 10
const MAX_SPEED : float = 25
var screen_size : Vector2i
const GROUND_WIDTH := 1296
var ground_b

func _ready() -> void:
	screen_size = get_window().size
	ground_b = $Ground.duplicate()
	add_child(ground_b)
	new_game()

func new_game():
	$Frog.position = PLAYER_STR_POS
	$Frog.velocity = Vector2i(0, 0)
	$Camera2D.position = CAMERA_STR_POS
	$Ground.position =Vector2i(0, 0)
	ground_b.position.x = GROUND_WIDTH

func camera_move(_speed):
	$Camera2D.position.x += speed
	

func _process(_delta: float) -> void:
	speed = START_SPEED
	$Frog.position.x += speed
	if $Frog.position.x >= 480:
		camera_move(speed)
	
	var left = $Camera2D.position.x - CAMERA_STR_POS.x
	
	for ground in [$Ground, ground_b]:
		if ground.position.x + GROUND_WIDTH <= left:
			ground.position.x += GROUND_WIDTH * 2
		
