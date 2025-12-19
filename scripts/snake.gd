extends CharacterBody2D

const GRAVITY = 980
@export var SPEED: float = -100.0
@onready var ray_cast_d = $RayCastD
@onready var ray_cast_f = $RayCastF
var facing_right = false
var count = false
@onready var timer = $Timer

func _physics_process(delta):
	if count == false:
		if !ray_cast_d.is_colliding() && is_on_floor():
			timer.start()
	elif count == true:
		if !ray_cast_d.is_colliding() && is_on_floor():
			flip()
	if ray_cast_f.is_colliding():
		flip()
	velocity.x = SPEED
	
	if not is_on_floor():
		velocity.y += GRAVITY * delta
		
	move_and_slide()


func flip():
	facing_right = !facing_right
	scale.x = abs(scale.x) * -1
	if facing_right:
		SPEED = abs(SPEED)
	else:
		SPEED = abs(SPEED) * -1
	count = false


func _on_timer_timeout():
	count = true
	timer.stop()
