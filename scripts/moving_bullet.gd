extends CharacterBody2D

@export var SPEED: float = 75
@onready var sprite = $AnimatedSprite2D
@onready var player = %Player
var direction
var check = false

func _ready():
	sprite.play("search_eye")


func _physics_process(_delta):
	if check == true:
		direction = (player.position - position).normalized()
		velocity = direction * SPEED
	elif check == false:
		velocity.x = 0
		velocity.y = 0
	move_and_slide()


func _on_check_range_body_entered(_body):
	check = true
	sprite.play("angry_eye")


func _on_check_range_body_exited(_body):
	check = false
	sprite.play("search_eye")
