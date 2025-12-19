extends AnimatableBody2D

@onready var ray_cast_2d = $RayCast2D
@onready var anim_player = $AnimationPlayer


func _process(_delta):
	if ray_cast_2d.is_colliding():
		anim_player.play("move")
