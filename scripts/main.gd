extends Node


const PLAYER_STR_POS := Vector2i(90, 500)
const CAMERA_STR_POS := Vector2i(640, 360)

var speed : float
const START_SPEED : float = 10
const MAX_SPEED : float = 25
var screen_size : Vector2i

func _ready() -> void:
	screen_size = get_window().size
	new_game()

func new_game():
	$Frog.position = PLAYER_STR_POS
	$Frog.velocity = Vector2i(0, 0)
	$Camera2D.position = CAMERA_STR_POS
	$Ground.position =Vector2i(0, 0)

func camera_move(speed):
	$Camera2D.position.x += speed
	

func _process(delta: float) -> void:
	speed = START_SPEED
	$Frog.position.x += speed
	if $Frog.position.x >= 600:
		camera_move(speed)
	
	if $Camera2D.position.x - $Ground.position.x > screen_size.x:
		$Ground.position.x += screen_size.x
		
