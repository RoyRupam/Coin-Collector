extends Node2D


func _ready():
	$Transition_out/Fade_transition.show()
	$Transition_out/Fade_transition/AnimationPlayer.play("fade_out")

func _physics_process(_delta):
	if Input.is_action_just_pressed("pause"):
		$Transition_in/Fade_transition.show()
		$Transition_in/Fade_transition/AnimationPlayer.play("fade_in")


func _on_button_pressed():
	$Transition_in/Fade_transition.show()
	$Transition_in/Fade_transition/AnimationPlayer.play("fade_in")


func _on_animation_player_animation_finished(_anim_name):
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")


func _on_animation2_player_animation_finished(_anim_name):
	$Transition_out/Fade_transition.hide()
