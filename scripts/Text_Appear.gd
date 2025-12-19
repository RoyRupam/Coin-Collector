extends Area2D

@onready var label_10 = $Label10
@onready var anim_player = $AnimationPlayer

func _on_body_entered(body):
	if body.name == "Player":
		anim_player.play("Text")
		
