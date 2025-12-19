extends Node2D

@onready var anim_player = $AnimationPlayer

func _ready():
	anim_player.play("bullet_move")


func _on_animation_player_animation_finished(anim_name):
	if anim_name == "bullet_move":
		anim_player.play("bullet2_move")
	elif anim_name == "bullet2_move":
		anim_player.play("bullet_move")
