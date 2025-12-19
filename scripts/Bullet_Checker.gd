extends Area2D

@onready var check_range = $Moving_Bullet/Check_Range
@onready var check_range2 = $Moving_Bullet2/Check_Range
@onready var check_range3 = $Moving_Bullet3/Check_Range
@onready var check_range4 = $Moving_Bullet4/Check_Range
@onready var check_range5 = $Moving_Bullet5/Check_Range
@onready var check_range6 = $Moving_Bullet6/Check_Range

func _on_body_entered(_body):
	check_range.monitoring = true
	check_range2.monitoring = true
	check_range3.monitoring = true
	check_range4.monitoring = true
	check_range5.monitoring = true
	check_range6.monitoring = true


func _on_body_exited(_body):
	check_range.monitoring = false
	check_range2.monitoring = false
	check_range3.monitoring = false
	check_range4.monitoring = false
	check_range5.monitoring = false
	check_range6.monitoring = false
