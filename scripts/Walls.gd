extends Area2D

@onready var tile_map = $TileMap

func _on_body_entered(body):
	if body.name == "Player" && Global.level_number == 2:
		tile_map.modulate.a = 0.3
	elif body.name == "Player" && Global.level_number == 3:
		tile_map.modulate.a = 0.5


func _on_body_exited(body):
	if body.name == "Player":
		tile_map.modulate.a = 1

