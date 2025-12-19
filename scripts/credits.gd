extends Node2D

@onready var player = $Player
@onready var you_win_sparkle = $You_Win_Sparkle
@onready var you_win_sound = $You_Win_Sparkle/You_Win_Sound
@onready var you_win = $You_Win
@onready var sparkle_timer = $You_Win_Sparkle/Sparkle_timer
@onready var credits_roll = $Credits_roll
@onready var button = $Button
var escape_checker = false

func _ready():
	$Transition_out/Fade_transition.show()
	$Transition_out/Fade_transition/AnimationPlayer.play("fade_out")
	Global.bg_music_checker = true
	sparkle_timer.start()
	if Global.credit_clicked_checker == true:
		you_win.hide()


func _physics_process(_delta):
	if escape_checker == true:
		if Input.is_action_just_pressed("pause"):
			$Transition_in/Fade_transition.show()
			$Transition_in/Fade_transition/AnimationPlayer.play("fade_in")


func _on_sparkle_timer_timeout():
	if Global.credit_clicked_checker == true:
		you_win_sparkle.hide()
		you_win_sound.stop()
	elif Global.credit_clicked_checker == false:
		you_win_sound.play()
		you_win_sparkle.show()
		you_win_sparkle.play("sparkle_yellow")


func _on_player_anim_animation_finished(_anim_name):
	player.play("idle")
	credits_roll.play("credits_rolling")
	you_win_sparkle.hide()
	sparkle_timer.stop()
	you_win_sound.stop()


func _on_credits_roll_animation_finished(_anim_name):
	you_win.hide()
	button.show()
	escape_checker = true


func _on_button_pressed():
	$Transition_in/Fade_transition.show()
	$Transition_in/Fade_transition/AnimationPlayer.play("fade_in")


func _on_animation_player_animation_finished(_anim_name):
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")


func _on_animation2_player_animation_finished(_anim_name):
	$Transition_out/Fade_transition.hide()


