extends CanvasLayer

@onready var current_level = $CurrentLevel
@onready var player_lives = $Lives
@onready var coins_collected = $Coins
@export var pause_checker: bool = true
@onready var button_bg = $Button_BG
@onready var music_on = $Button_BG/Music_On
@onready var music_off = $Button_BG/Music_Off
@onready var sfx_on = $Button_BG/SFX_On
@onready var sfx_off = $Button_BG/SFX_Off
@onready var fade = $Fade
var music_bus = AudioServer.get_bus_index("Music")
var sfx_bus = AudioServer.get_bus_index("SFX")

func _ready():
	if Global.music_death_checker == true and Global.music_button_checker == true:
		music_on.hide()
		music_off.show()
		Global.music_death_checker = false
	if Global.sfx_death_checker == true and Global.sfx_button_checker == true:
		sfx_on.hide()
		sfx_off.show()
		Global.sfx_death_checker = false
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

func _process(_delta):
	if Global.hud_blocker == false:
		if Input.is_action_just_pressed("pause"):
			fade.visible = true
			fade.modulate.a = 0.75
			button_clicked()

func _on_button_pressed():
	if Global.hud_blocker == false:
		fade.visible = true
		fade.modulate.a = 0.75
		button_clicked()

func pause():
	if pause_checker:
		$HUD_BG.play()
		get_tree().set_deferred("paused",true)

func resume():
	if pause_checker:
		get_tree().set_deferred("paused",false)

func button_clicked():
	if !get_tree().paused:
		pause()
		button_bg.visible = true
	else:
		resume()
		fade.modulate.a = 0
		button_bg.visible = false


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


func _on_exit_pressed():
	$Transition/Fade_transition.show()
	$Transition/Fade_transition/AnimationPlayer.play("fade_in")


func _on_animation_player_animation_finished(_anim_name):
	resume()
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")


func _on_resume_pressed():
	resume()
	fade.modulate.a = 0
	button_bg.visible = false


func level(num):
	current_level.text = "Lvl " + str(num)

func lives(num):
	player_lives.text = "   " + str(num)

func coins(num):
	coins_collected.text = "   " + str(num)
