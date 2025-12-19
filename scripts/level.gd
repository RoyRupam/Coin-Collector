extends Node2D

@export var level_num = 0
@onready var level_bg_music = $Level_BG

func _ready():
	$Transition/Fade_transition/AnimationPlayer.play("fade_out")
	Global.bg_music_checker = true
	MainMenuBgMusic.stop_music()
	$HUD.level(level_num)
	Global.level_number = level_num
	if Global.level_number == 2:
		Global.coins_collected = 40
	elif Global.level_number == 3:
		Global.coins_collected = 80
	
	set_lives_label()
	for life in $One_Ups.get_children():
		life.one_up_collected.connect(_on_one_up_collected)
	
	set_coins_label()
	for coin in $Coins.get_children():
		coin.coin_collected.connect(_on_coin_collected)


func _physics_process(_delta):
	if Global.audio_checker == false:
		level_bg_music.stop()


func _on_one_up_collected():
	set_lives_label()


func set_lives_label():
	$HUD.lives(Global.player_lives)


func _on_coin_collected():
	set_coins_label()


func set_coins_label():
	$HUD.coins(Global.coins_collected)


func _on_castle_player_entered(level):
	get_tree().change_scene_to_file.call_deferred(level)


func _on_castle_2_player_entered(level):
	get_tree().change_scene_to_file.call_deferred(level)
