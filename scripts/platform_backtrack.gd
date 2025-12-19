extends AnimatableBody2D

@onready var anim_player = $AnimationPlayer
var area_checker = true

func _on_area_2d_body_entered(_body):
	if area_checker == true:
		anim_player.play("start_once")
	elif area_checker == false:
		anim_player.play("start_backwards")


func _on_area_2d_body_exited(_body):
	anim_player.pause()


func _on_animation_player_animation_finished(anim_name):
	if anim_name == "start_once":
		area_checker = false
		anim_player.play("start_backwards")
	elif anim_name == "start_backwards":
		anim_player.play("start_once")

