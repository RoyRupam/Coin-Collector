extends AnimatableBody2D

@onready var anim_player = $AnimationPlayer
@onready var timer = $Timer

func _on_area_2d_body_entered(body):
	if body.name == "Player":
		timer.start()


func _on_timer_timeout():
	anim_player.play("flicker")
