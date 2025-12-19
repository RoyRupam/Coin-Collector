extends Path2D


@export var loop: bool = true
@export var speed: float = 2.0
@export var speed_scale: float = 1.0

@onready var path = $PathFollow2D
@onready var animation = $AnimationPlayer

func _ready():
	if not loop:
		animation.play("p5")
		animation.speed_scale = speed_scale
		set_process(false)

func _process(_delta):
	path.progress += speed
