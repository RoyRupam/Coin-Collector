extends Node2D

@onready var open_door_1 = $Door_Entered/OpenDoor1
@onready var close_door_1 = $Door_Entered/CloseDoor1
@onready var open_door_2 = $OpenDoor2
@onready var close_door_2 = $CloseDoor2


func _ready():
	open_door_1.visible = true
	close_door_1.visible = false
	open_door_2.visible = false
	close_door_2.visible = true
	

func _process(_delta):
	if Global.coins_collected == 80:
		open_door_2.visible = true
		close_door_2.visible = false


func _on_door_entered_body_exited(body):
	if body.name == "Player":
		open_door_1.visible = false
		close_door_1.visible = true
