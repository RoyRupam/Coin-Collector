extends Area2D

@onready var timer = $Timer
@onready var death_sfx = $Death_SFX

func _on_body_entered(_body):
	Engine.time_scale = 0.5
	Global.audio_checker = false
	Global.killzone_entered = true
	Global.hud_blocker = true
	death_sfx.play()
	timer.start()


func _on_body_exited(_body):
	$".".collision_mask = 0


func _on_timer_timeout():
	Engine.time_scale = 1
	Global.player_lives -= 1
	Global.killzone_entered = false
	Global.audio_checker = true
	Global.music_death_checker = true
	Global.sfx_death_checker = true
	Global.hud_blocker = false
	if Global.level_number == 1 && Global.coins_collected <= 40:
		Global.coins_collected = 0
	elif Global.level_number == 2 && Global.coins_collected <= 80:
		Global.coins_collected = 40
	elif Global.level_number == 3 && Global.coins_collected <= 120:
		Global.coins_collected = 80
	if Global.player_lives == 0:
		Global.player_lives = 5
		Global.coins_collected = 0
		get_tree().change_scene_to_file("res://scenes/game_over.tscn")
	else:
		get_tree().reload_current_scene()

