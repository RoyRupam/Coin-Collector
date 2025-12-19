extends Area2D

@onready var animated_sprite = $AnimatedSprite2D
@export var level = ""
signal player_entered(level)

func _process(_delta):
	if Global.coins_collected < 40 and level == "res://scenes/level_2.tscn":
		animated_sprite.play("door_close")
	elif Global.coins_collected == 40 and level == "res://scenes/level_2.tscn":
		animated_sprite.play("door_open")
	elif Global.coins_collected < 120 and level == "res://scenes/credits.tscn":
		animated_sprite.play("door_close")
	elif Global.coins_collected == 120 and level == "res://scenes/credits.tscn":
		animated_sprite.play("door_open")

func _on_body_entered(body):
	if body.name == "Player":
		if Global.coins_collected == 40 and level == "res://scenes/level_2.tscn":
			transition_on()
		elif Global.coins_collected == 80 and level == "res://scenes/level_3.tscn":
			transition_on()
		elif Global.coins_collected == 120 and level == "res://scenes/credits.tscn":
			transition_on()

func _on_animation_player_animation_finished(_anim_name):
	player_entered.emit(level)

func transition_on():
	$Transition/Fade_transition.show()
	$Transition/Fade_transition/AnimationPlayer.play("fade_in")
