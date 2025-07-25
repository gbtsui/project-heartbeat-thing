extends CharacterBody2D

@onready var game_scene = load("res://Scenes/game.tscn")
@onready var scene_manager = get_node("/root/SceneManager")
@onready var game_actual = get_node_or_null("/root/SceneManager/Game")

# Sprite Variables
@onready var sprite: Sprite2D = get_node("Sprite2D")

var texture_full_health = preload("res://Assets/Sprites/Samantha_full_health.png")
var texture_damaged1 = preload("res://Assets/Sprites/Samantha_damaged1.png")
var texture_damaged2 = preload("res://Assets/Sprites/Samantha_damaged2.png")

# Standard Movement Variables
var canDoubleJump : bool
@export var moveSpeed : float
@export var jumpHeight : float

# Dash Variables
var dashing : bool
var dashTimer : float
@export var dashSpeed : float
@export var dashTime : float
var canDash : bool

# Health Variables
@export var playerHealth : float
@export var maxPlayerHealth : float
@export var invincibilityCooldown : float
var invinicibilityTimer : float
var playerDead : bool

# Attack Variables
var attackR
var attackU
var attackD
var attackTimer : float
var attackTime = 0.5
var attackCooldown = 1
var atkCooldownTimer : float
var isAttacking : bool

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	attackR = get_node("AttackHitbox-R")
	attackU = get_node("AttackHitbox-U")
	attackD = get_node("AttackHitbox-D")
	attackR.get_child(0).disabled = true
	attackU.get_child(0).disabled = true
	attackD.get_child(0).disabled = true
	playerDead = false
	
	_update_player_sprite()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	# Attack Code
	if (Input.is_action_just_pressed("attack") and atkCooldownTimer <= 0 and attackTimer <= 0):
		isAttacking = true
		if (Input.is_action_pressed("up")):
			attackU.get_child(0).disabled = false
		elif (Input.is_action_pressed("down")):
			attackD.get_child(0).disabled = false
		else:
			attackR.get_child(0).disabled = false
		attackTimer = attackTime
	if (attackTimer >= 0):
		attackTimer -= delta
	if (attackTimer <= 0 and isAttacking == true):
		isAttacking = false
		atkCooldownTimer = attackCooldown
		attackR.get_child(0).disabled = true
		attackU.get_child(0).disabled = true
		attackD.get_child(0).disabled = true
	if (atkCooldownTimer >= 0):
		atkCooldownTimer -= delta
		
	if (!dashing):
		# X Movement Code
		if (Input.is_action_pressed("left")):
			velocity.x -= moveSpeed
		if (Input.is_action_pressed("right")):
			velocity.x += moveSpeed
		velocity.x *= 0.9
		# Gravity Code
		velocity.y += 20
	
		# Jumping Code
		if (Input.is_action_just_pressed("jump") and canDoubleJump):
			velocity.y = -jumpHeight
			canDoubleJump = false
		if (is_on_floor()):
			canDoubleJump = true
			canDash = true
			if (Input.is_action_just_pressed("jump")):
				velocity.y = -jumpHeight
	
	# Dashing Code
	if (Input.is_action_just_pressed("dash") and !dashing and canDash):
		dashing = true
		canDash = false
		dashTimer = dashTime
		velocity.x = 0
		velocity.y = 0
		if (Input.is_action_pressed("left")):
			velocity.x -= dashSpeed
		if (Input.is_action_pressed("right")):
			velocity.x += dashSpeed
		if (Input.is_action_pressed("up")):
			velocity.y -= dashSpeed
		if (Input.is_action_pressed("down")):
			velocity.y += dashSpeed
	if (dashTimer > 0):
		dashTimer -= delta
	elif (dashing):
		dashing = false
	move_and_slide()
	
	# Invincibility Code
	if (invinicibilityTimer > 0):
		invinicibilityTimer -= delta
	
	if (playerDead == true):
		playerDead = false
		respawn_at_checkpoint()


func _on_area_2d_area_entered(area: Area2D) -> void:
	if (area.is_in_group("Hazards") and invinicibilityTimer <= 0):
		playerHealth -= 1
		invinicibilityTimer = invincibilityCooldown
		print("Ouch! You Took Damage!")
		_update_player_sprite() # <-- Add this here
		if (playerHealth <= 0):
			respawn_at_checkpoint()

func respawn_at_checkpoint():
	if (game_actual and is_instance_valid(game_actual)):
		var next_cp = game_actual.nextCheckpoint
		var game_instance = game_scene.instantiate()
		game_instance.checkpoint = game_actual.nextCheckpoint
		scene_manager.add_child(game_instance)
		game_actual.queue_free()

func _update_player_sprite() -> void:
	if (playerHealth >= 3):
		sprite.texture = texture_full_health
	elif (playerHealth == 2):
		sprite.texture = texture_damaged1
	elif (playerHealth == 1):
		sprite.texture = texture_damaged2
