extends CharacterBody2D

@export var SPEED: float = 100.0
@export var direction = 0

@onready var ray_cast_rd = $RayCastRD
@onready var ray_cast_ld = $RayCastLD
@onready var sprite = $Sprite2D
@onready var shape = $Killzone/CollisionPolygon2D

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta):
	if direction == -1:
		face()
	elif direction == 1:
		sprite.flip_h = true
		shape.scale.x = -1
		face()
	
	position.x += direction * SPEED * delta

func face():
	if ray_cast_rd.is_colliding():
		direction = -1
		sprite.flip_h = false
		shape.scale.x = 1
	if ray_cast_ld.is_colliding():
		direction = 1
		sprite.flip_h = true
		shape.scale.x = -1
