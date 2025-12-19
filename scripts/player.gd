extends CharacterBody2D

class_name Player

enum PLAYER_STATE { MOVE, CLIMB, DEATH }

var _state = PLAYER_STATE.MOVE

const SPEED: float = 130.0
const JUMP_VELOCITY: float = -300.0
const GRAVITY: float = 980.0
var JUMP_AVAILABLE: bool = true
@export var Coyote_Time: float = 0.2

@export var sfx_jump : AudioStream
@export var sfx_footsteps : AudioStream

var footstep_frames : Array = [1,5,9,13]

@onready var animated_sprite = $AnimatedSprite2D
@onready var ladder_check = $LadderCheck

# Setting Audio value to null in ready function
func _ready():
	%sfx_player.stream = null

func _physics_process(delta):
	# Getting the direction as input: -1, 0, 1
	var direction = Vector2.ZERO
	direction.x = Input.get_axis("move_left", "move_right")
	direction.y = Input.get_axis("jump", "move_down")
	
	match _state:
		PLAYER_STATE.MOVE: move_state(direction,delta)
		PLAYER_STATE.CLIMB: climb_state(direction)
		PLAYER_STATE.DEATH: death_state(delta)
	move_and_slide()


# Player move_state
func move_state(direction,delta):
	if is_on_ladder() and Input.is_action_just_pressed("jump"):
		_state = PLAYER_STATE.CLIMB
	
	
	if Global.killzone_entered == true:
		_state = PLAYER_STATE.DEATH
	
		# For Going down
	if Input.is_action_just_pressed("move_down"):
			position.y += 2
	
		# Add the gravity.
	if not is_on_floor():
		if JUMP_AVAILABLE:
			get_tree().create_timer(Coyote_Time).timeout.connect(Coyote_Timeout)
		velocity.y += GRAVITY * delta
	else:
		JUMP_AVAILABLE = true

	# Handle jump.
	if Input.is_action_just_pressed("jump") and JUMP_AVAILABLE:
		load_sfx(sfx_jump)
		%sfx_player.play()
		velocity.y = JUMP_VELOCITY
		JUMP_AVAILABLE = false
	
	# Flipping the Sprite
	if direction.x > 0:
		animated_sprite.flip_h = false
	elif direction.x < 0:
		animated_sprite.flip_h = true
	
	#Play Animations
	if is_on_floor():
		if direction.x == 0:
			animated_sprite.play("idle")
		else:
			animated_sprite.play("run")
	else:
		animated_sprite.play("jump")
	
	if direction.x:
		velocity.x = direction.x * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

# Player climb_state
func climb_state(direction):
	if not is_on_ladder():
		_state = PLAYER_STATE.MOVE
	if Global.killzone_entered == true:
		_state = PLAYER_STATE.DEATH
	if velocity.y != 0 or velocity.x != 0:
		animated_sprite.play("run")
	else:
		animated_sprite.play("idle")
	if direction.x > 0:
		animated_sprite.flip_h = false
	elif direction.x < 0:
		animated_sprite.flip_h = true
	velocity.y = direction.y * 100
	velocity.x = direction.x * 100


# Checking for collision of player is on ladder
func is_on_ladder():
	if not ladder_check.is_colliding(): return false
	var collider = ladder_check.get_collider()
	if not collider is Ladder: return false
	return true


# Player death_state
func death_state(delta):
	if Global.killzone_entered == true:
		animated_sprite.play("death")
		velocity.x = 0
		if not is_on_floor():
			velocity.y += GRAVITY * delta
		$".".collision_layer = 0
	if Global.killzone_entered == false:
		_state = PLAYER_STATE.MOVE


#Coyote Time
func Coyote_Timeout():
	JUMP_AVAILABLE = false


# Audio loader and setter
func load_sfx(sfx_to_load):
	if %sfx_player.stream != sfx_to_load:
		%sfx_player.stop()
		%sfx_player.stream = sfx_to_load

func _on_animated_sprite_2d_frame_changed():
	if animated_sprite.animation == "idle" : return
	if animated_sprite.animation == "jump" : return
	load_sfx(sfx_footsteps)
	if animated_sprite.frame in footstep_frames: %sfx_player.play()
