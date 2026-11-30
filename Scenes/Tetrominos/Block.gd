extends CharacterBody2D

@export var GRID_SIZE = 32
@export var moveAmount = 0

#handle movement in general
func move(axis: Vector2):
	print(axis)
	position = axis
	

#timer for vertical movement
func _on_timer_timeout() -> void:
	moveAmount = moveAmount + GRID_SIZE
	move(Vector2(576.0, moveAmount))
	print(moveAmount)


func _process(delta: float) -> void:
	#var moveX = Input.get_axis("A", "D") * GRID_SIZE
	
	
	if Input.is_action_just_pressed("A"):
		move(Vector2(5, ))
	
