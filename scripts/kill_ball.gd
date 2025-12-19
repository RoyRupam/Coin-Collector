extends CharacterBody2D

@onready var animated_sprite = $AnimatedSprite2D
@onready var first_line_1 = $Killzone/First_Line1
@onready var first_line_2 = $Killzone/First_Line2
@onready var second_line_1 = $Killzone/Second_Line1
@onready var second_line_2 = $Killzone/Second_Line2

func _physics_process(_delta):
	match animated_sprite.frame:
		0:
			first_line_1.disabled = true
			first_line_2.disabled = true
			second_line_1.disabled = true
			second_line_2.disabled = true
		1:
			first_line_1.disabled = true
			first_line_2.disabled = true
			second_line_1.disabled = true
			second_line_2.disabled = true
		2:
			first_line_1.disabled = false
			first_line_2.disabled = false
		3:
			second_line_1.disabled = false
			second_line_2.disabled = false
			first_line_1.disabled = true
			first_line_2.disabled = true
		4:
			second_line_1.disabled = true
			second_line_2.disabled = true
		5:
			first_line_1.disabled = true
			first_line_2.disabled = true
			second_line_1.disabled = true
			second_line_2.disabled = true
		6:
			first_line_1.disabled = true
			first_line_2.disabled = true
			second_line_1.disabled = true
			second_line_2.disabled = true
