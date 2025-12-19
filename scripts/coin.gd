extends Area2D

@onready var animation_player = $AnimationPlayer

signal coin_collected

func _on_body_entered(body):
	if body.name == "Player":
		Global.coins_collected += 1
		coin_collected.emit()
		animation_player.play("pickup")
