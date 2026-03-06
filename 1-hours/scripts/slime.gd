extends Node2D

const SPEED = 60
var direction = 1

@onready var ray_cast_right = $RayCastRight
@onready var ray_cast_left = $RayCastLeft
@onready var animated_sprite = $AnimatedSprite2D

func _process(delta):
	# Agar right wall se takra raha hai, to left ki taraf jao
	if ray_cast_right.is_colliding():
		direction = -1
		animated_sprite.flip_h = true  # Flip right se left
	
	# Agar left wall se takra raha hai, to right ki taraf jao
	elif ray_cast_left.is_colliding():
		direction = 1
		animated_sprite.flip_h = false # Flip left se right
	
	# Movement update
	position.x += direction * SPEED * delta
