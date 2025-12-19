extends Node

var coins_collected = 0
var level_number = 0
var player_lives = 10
var killzone_entered = false
var credit_clicked_checker = false
var audio_checker = true
var music_death_checker = false
var music_button_checker = false
var sfx_death_checker = false
var sfx_button_checker = false
var death_result = false
var bg_music_checker = false
var hud_blocker = false

# Called when the node enters the scene tree for the first time.
func _ready():
	print_debug(coins_collected)
	print_debug("Global Script")
