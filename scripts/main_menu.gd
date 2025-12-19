extends Node2D

@onready var music_on = $Buttons/Control/Music_On
@onready var music_off = $Buttons/Control/Music_Off
@onready var sfx_on = $Buttons/Control/SFX_On
@onready var sfx_off = $Buttons/Control/SFX_Off
var button_type = null
var music_bus = AudioServer.get_bus_index("Music")
var sfx_bus = AudioServer.get_bus_index("SFX")

func _ready():
	if !OS.has_feature("pc"):
		$Buttons/Control/Exit.hide()
		$Buttons/Control/Tips.position.x = 85
	$Transition_out/Fade_transition.show()
	$Transition_out/Fade_transition/AnimationPlayer.play("fade_out")
	Global.player_lives = 5
	Global.coins_collected = 0
	if Global.bg_music_checker == true:
		MainMenuBgMusic.start_music()
		Global.bg_music_checker = false
	if Global.music_button_checker == true:
		music_on.hide()
		music_off.show()
	elif Global.music_button_checker == false:
		music_on.show()
		music_off.hide()
	if Global.sfx_button_checker == true:
		sfx_on.hide()
		sfx_off.show()
	elif Global.sfx_button_checker == false:
		sfx_on.show()
		sfx_off.hide()


func _on_new_game_pressed():
	button_type = "new_game"
	$Transition_in/Fade_transition.show()
	$Transition_in/Fade_transition/AnimationPlayer.play("fade_in")


func _on_controls_pressed():
	button_type = "controls"
	$Transition_in/Fade_transition.show()
	$Transition_in/Fade_transition/AnimationPlayer.play("fade_in")


func _on_tips_pressed():
	button_type = "tips"
	$Transition_in/Fade_transition.show()
	$Transition_in/Fade_transition/AnimationPlayer.play("fade_in")


func _on_credits_pressed():
	button_type = "credits"
	$Transition_in/Fade_transition.show()
	$Transition_in/Fade_transition/AnimationPlayer.play("fade_in")
	Global.credit_clicked_checker = true


func _on_exit_pressed():
	$Transition_in/Fade_transition.show()
	$Transition_in/Fade_transition/AnimationPlayer.play("fade_in")
	$Buttons/Control/Exit/exit_timer.start()


func _on_exit_timer_timeout():
	get_tree().quit()


func _on_music_on_pressed():
	music_on.visible = false
	music_off.visible = true
	AudioServer.set_bus_mute(music_bus, not AudioServer.is_bus_mute(music_bus))
	Global.music_button_checker = true


func _on_music_off_pressed():
	music_on.visible = true
	music_off.visible = false
	AudioServer.set_bus_mute(music_bus, not AudioServer.is_bus_mute(music_bus))
	Global.music_button_checker = false


func _on_sfx_on_pressed():
	sfx_on.visible = false
	sfx_off.visible = true
	AudioServer.set_bus_mute(sfx_bus, not AudioServer.is_bus_mute(sfx_bus))
	Global.sfx_button_checker = true


func _on_sfx_off_pressed():
	sfx_on.visible = true
	sfx_off.visible = false
	AudioServer.set_bus_mute(sfx_bus, not AudioServer.is_bus_mute(sfx_bus))
	Global.sfx_button_checker = false


func _on_animation_player_animation_finished(_anim_name):
	if button_type == "new_game":
		get_tree().change_scene_to_file("res://scenes/level_1.tscn")
		MainMenuBgMusic.stop_music()
	elif button_type == "controls":
		get_tree().change_scene_to_file("res://scenes/controls.tscn")
	elif button_type == "tips":
		get_tree().change_scene_to_file("res://scenes/tips.tscn")
	elif button_type == "credits":
		get_tree().change_scene_to_file("res://scenes/credits.tscn")
		MainMenuBgMusic.stop_music()


func _on_animation_player2_animation_finished(_anim_name):
	$Transition_out/Fade_transition.hide()
