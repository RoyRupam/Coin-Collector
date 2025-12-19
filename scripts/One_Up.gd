extends Area2D

@onready var anim_player = $AnimationPlayer
@onready var pick_one_up = $Pickup
@onready var anim_sprite = $AnimatedSprite2D

signal one_up_collected

func _ready():
	anim_player.play("one_up")
	anim_sprite.hide()

func _on_body_entered(body):
	if body.name == "Player":
		anim_sprite.show()
		Global.player_lives += 1
		one_up_collected.emit()
		anim_sprite.play("shine")
		pick_one_up.play("pickup")
