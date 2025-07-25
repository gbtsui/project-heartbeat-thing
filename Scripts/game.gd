extends Node2D

@onready var audio_scene = get_node("AudioStreamPlayer2D")
@onready var rotate_node = get_node("Rotate")
@export var checkpoint : int ## This is the checkpoint this attempt started at!
@export var nextCheckpoint : int ## This will be the checkpoint we will spawn next time!
# Vortex Variables
var vortexSpawnTimer : float
var vortexSpawnTime = 8
var vortexSpawn : bool
@onready var vortex_scene = preload("res://Scenes/vortex.tscn")

# Pellet Variables
@onready var pellet_scene = preload("res://Scenes/pellet.tscn")

# Fireball Variables
@onready var fireball_scene = preload("res://Scenes/fireball.tscn")

# Sawblade Variables
@onready var sawblade_scene = preload("res://Scenes/sawblade.tscn")

# Grenade Variables
@onready var grenade_scene = preload("res://Scenes/grenade.tscn")
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	nextCheckpoint = checkpoint
	if (checkpoint == 2):
		audio_scene.offset = 86.66
		audio_scene.audioTimer = 0
	elif (checkpoint == 1):
		audio_scene.offset = 50.10
		audio_scene.audioTimer = 0
	elif (checkpoint == 0):
		# Phase 1 - Nightmares Ascend
		await get_tree().create_timer(5).timeout
		## Vortex Phase
		makeVortex(575, 325, 0.25, 0.25, 3, 0.5, 50)
		await get_tree().create_timer(3.33).timeout
		
		for n in 6:
			makePellet(575, 325, 2, 0)
			makePellet(575, 325, 2, 90)
			makePellet(575, 325, 2, 180)
			makePellet(575, 325, 2, 270)
			await get_tree().create_timer(0.84).timeout
			
			makePellet(575, 325, 2, 22.5)
			makePellet(575, 325, 2, 112.5)
			makePellet(575, 325, 2, 202.5)
			makePellet(575, 325, 2, 292.5)
			await get_tree().create_timer(0.84).timeout
			
			makePellet(575, 325, 2, 45)
			makePellet(575, 325, 2, 135)
			makePellet(575, 325, 2, 225)
			makePellet(575, 325, 2, 315)
			await get_tree().create_timer(0.84).timeout
			
			makePellet(575, 325, 2, 67.5)
			makePellet(575, 325, 2, 157.5)
			makePellet(575, 325, 2, 247.5)
			makePellet(575, 325, 2, 337.5)
			await get_tree().create_timer(0.84).timeout
		for n in 2:
			makePellet(575, 325, 2, 0)
			makePellet(575, 325, 2, 90)
			makePellet(575, 325, 2, 180)
			makePellet(575, 325, 2, 270)
			makeGrenade(80, 75, 0, 2.25)
			await get_tree().create_timer(0.84).timeout
			
			makePellet(575, 325, 2, 22.5)
			makePellet(575, 325, 2, 112.5)
			makePellet(575, 325, 2, 202.5)
			makePellet(575, 325, 2, 292.5)
			await get_tree().create_timer(0.84).timeout
			
			makePellet(575, 325, 2, 45)
			makePellet(575, 325, 2, 135)
			makePellet(575, 325, 2, 225)
			makePellet(575, 325, 2, 315)
			makeGrenade(1050, 75, 0, 2)
			await get_tree().create_timer(0.84).timeout
			
			makePellet(575, 325, 2, 67.5)
			makePellet(575, 325, 2, 157.5)
			makePellet(575, 325, 2, 247.5)
			makePellet(575, 325, 2, 337.5)
			await get_tree().create_timer(0.84).timeout
			
			makePellet(575, 325, 2, 0)
			makePellet(575, 325, 2, 90)
			makePellet(575, 325, 2, 180)
			makePellet(575, 325, 2, 270)
			makeGrenade(300, 75, 0, 2.5)
			await get_tree().create_timer(0.84).timeout
			
			makePellet(575, 325, 2, 22.5)
			makePellet(575, 325, 2, 112.5)
			makePellet(575, 325, 2, 202.5)
			makePellet(575, 325, 2, 292.5)
			await get_tree().create_timer(0.84).timeout
			
			makePellet(575, 325, 2, 45)
			makePellet(575, 325, 2, 135)
			makePellet(575, 325, 2, 225)
			makePellet(575, 325, 2, 315)
			makeGrenade(960, 75, 0, 1.75)
			await get_tree().create_timer(0.84).timeout
			
			makePellet(575, 325, 2, 67.5)
			makePellet(575, 325, 2, 157.5)
			makePellet(575, 325, 2, 247.5)
			makePellet(575, 325, 2, 337.5)
			await get_tree().create_timer(0.84).timeout
		
		makePellet(575, 325, 2, 0)
		makePellet(575, 325, 2, 90)
		makePellet(575, 325, 2, 180)
		makePellet(575, 325, 2, 270)
		await get_tree().create_timer(0.84).timeout
		
		makePellet(575, 325, 2, 22.5)
		makePellet(575, 325, 2, 112.5)
		makePellet(575, 325, 2, 202.5)
		makePellet(575, 325, 2, 292.5)
		await get_tree().create_timer(0.84).timeout
		
		makePellet(575, 325, 2, 45)
		makePellet(575, 325, 2, 135)
		makePellet(575, 325, 2, 225)
		makePellet(575, 325, 2, 315)
		await get_tree().create_timer(0.84).timeout
		
		makePellet(575, 325, 2, 67.5)
		makePellet(575, 325, 2, 157.5)
		makePellet(575, 325, 2, 247.5)
		makePellet(575, 325, 2, 337.5)
		await get_tree().create_timer(0.84).timeout
		
		makePellet(575, 325, 2, 0)
		makePellet(575, 325, 2, 90)
		makePellet(575, 325, 2, 180)
		makePellet(575, 325, 2, 270)
		await get_tree().create_timer(0.84).timeout
		
		makePellet(575, 325, 2, 22.5)
		makePellet(575, 325, 2, 112.5)
		makePellet(575, 325, 2, 202.5)
		makePellet(575, 325, 2, 292.5)
		await get_tree().create_timer(0.84).timeout
		
		makePellet(575, 325, 2, 45)
		makePellet(575, 325, 2, 135)
		makePellet(575, 325, 2, 225)
		makePellet(575, 325, 2, 315)
		await get_tree().create_timer(0.84).timeout
		
		makePellet(575, 325, 2, 67.5)
		makePellet(575, 325, 2, 157.5)
		makePellet(575, 325, 2, 247.5)
		makePellet(575, 325, 2, 337.5)
		makeGrenade(575, 75, 0, 2.6)
		await get_tree().create_timer(0.84).timeout
		
		makePellet(575, 325, 2, 45)
		makePellet(575, 325, 2, 135)
		makePellet(575, 325, 2, 225)
		makePellet(575, 325, 2, 315)
		await get_tree().create_timer(0.84).timeout
		
		makePellet(575, 325, 2, 67.5)
		makePellet(575, 325, 2, 157.5)
		makePellet(575, 325, 2, 247.5)
		makePellet(575, 325, 2, 337.5)
		makeGrenade(245, 75, 0, 3)
		await get_tree().create_timer(0.84).timeout
		
		makePellet(575, 325, 2, 45)
		makePellet(575, 325, 2, 135)
		makePellet(575, 325, 2, 225)
		makePellet(575, 325, 2, 315)
		await get_tree().create_timer(0.84).timeout
		
		makePellet(575, 325, 2, 67.5)
		makePellet(575, 325, 2, 157.5)
		makePellet(575, 325, 2, 247.5)
		makePellet(575, 325, 2, 337.5)
		makeGrenade(700, 75, 0, 1.5)
		await get_tree().create_timer(0.84).timeout
		
		makePellet(575, 325, 2, 45)
		makePellet(575, 325, 2, 135)
		makePellet(575, 325, 2, 225)
		makePellet(575, 325, 2, 315)
		await get_tree().create_timer(0.84).timeout
		
		makePellet(575, 325, 2, 67.5)
		makePellet(575, 325, 2, 157.5)
		makePellet(575, 325, 2, 247.5)
		makePellet(575, 325, 2, 337.5)
		makeGrenade(300, 75, 0, 3)
		await get_tree().create_timer(0.84).timeout
		
		makePellet(575, 325, 2, 45)
		makePellet(575, 325, 2, 135)
		makePellet(575, 325, 2, 225)
		makePellet(575, 325, 2, 315)
		await get_tree().create_timer(0.84).timeout
		
		makePellet(575, 325, 2, 67.5)
		makePellet(575, 325, 2, 157.5)
		makePellet(575, 325, 2, 247.5)
		makePellet(575, 325, 2, 337.5)
		makeGrenade(800, 75, 0, 2)
		await get_tree().create_timer(0.84).timeout
	nextCheckpoint = 1
	makeGrenade(650, 75, 0, 2.2)
	await get_tree().create_timer(0.84).timeout
	makeGrenade(430, 75, 0, 1.8)
	await get_tree().create_timer(0.84).timeout
	makeGrenade(750, 75, 0, 2.4)
	await get_tree().create_timer(0.84).timeout
	makeGrenade(590, 75, 0, 2.7)
	await get_tree().create_timer(0.42).timeout
	makeGrenade(330, 75, 0, 2.3)
	await get_tree().create_timer(0.42).timeout
	makeGrenade(120, 75, 0, 1.9)
	await get_tree().create_timer(0.42).timeout
	makeGrenade(720, 75, 0, 2.1)
	await get_tree().create_timer(0.42).timeout
	makeGrenade(835, 75, 0, 2.8)
	await get_tree().create_timer(0.42).timeout
	makeGrenade(575, 75, 0, 3)
	
	# Phase 2 - Nightmares Ascend
	await get_tree().create_timer(2).timeout
	## Fireball Phase
	### Left Wall = 0 Degrees | Right Wall = 180 Degrees | Ceiling = 270 Degrees
	makeFireball(1125, 575, 5, 180, 10) # Right Wall 1 - Bottom | First Growl - 56.77
	makeFireball(25, 82.14, 5, 0, 10.83) # Left Wall 1 - Top | Second Growl - 56.77
	await get_tree().create_timer(0.83).timeout
	makeFireball(485, 25, 5, 270, 10.83) # Ceiling 1 - Middle-Left | Third Growl - 57.60
	makeFireball(1125, 328.56, 5, 180, 11.67) # Right Wall 2 - Middle | Fourth Growl - 57.60
	await get_tree().create_timer(0.84).timeout
	makeFireball(20, 575, 5, 0, 11.67) # Left Wall 2 - Bottom | Fifth Growl - 58.43
	makeFireball(665, 25, 5, 270, 13.34) # Ceiling 2 - Middle-Right | Sixth Growl - 58.43
	await get_tree().create_timer(0.83).timeout
	makeFireball(845, 25, 5, 270, 14.16) # Ceiling 3 - Right | Seventh Growl - 59.27
	makeFireball(20, 328.56, 5, 0, 15) # Left Wall 3 - Middle | Eighth Growl - 59.27
	await get_tree().create_timer(0.83).timeout
	makeFireball(1125, 82.14, 5, 180, 15) # Right Wall 3 - Top | Ninth Growl - 1:00.10
	makeFireball(1125, 164.28, 5, 180, 15.83) # Right Wall 4 - Top-Top-Middle | Tenth Growl - 1:00.10
	await get_tree().create_timer(0.42).timeout
	makeFireball(305, 25, 5, 270, 16.25) # Ceiling 4 - Left | Eleventh Growl - 1:00.52
	makeFireball(1025, 25, 5, 270, 17.91) # Ceiling 5 - Far Right | Twelfth Growl - 1:00.52
	await get_tree().create_timer(0.41).timeout
	makeFireball(20, 246.42, 5, 0, 19.17) # Left Wall 4 - Top-Middle | Thirteenth Growl - 1:00.93
	makeFireball(1125, 410.7, 5, 180, 20) # Right Wall 5 - Bottom-Middle | Fourteenth Growl - 1:00.93
	await get_tree().create_timer(0.42).timeout
	makeFireball(20, 410.7, 5, 0, 20.42) # Left Wall 5 - Bottom-Middle | Fifteenth Growl - 1:01.35
	makeFireball(20, 164.28, 5, 0, 21.25) # Left Wall 6 - Top-Top-Middle | Sixteenth Growl - 1:01.35
	await get_tree().create_timer(0.42).timeout
	makeFireball(1125, 246.42, 5, 180, 21.66) # Right Wall 6 - Top-Middle | Seventeenth Growl - 1:01.77
	makeFireball(20, 492.84, 5, 0, 23.33) # Left Wall 7 - Bottom-Bottom-Middle | Eighteenth Growl - 1:01.77
	await get_tree().create_timer(0.41).timeout
	makeFireball(1125, 492.84, 5, 180, 24.59) # Right Wall 7 - Bottom-Bottom-Middle | Ninteenth Growl - 1:02.18
	makeFireball(125, 25, 5, 270, 25.42) # Ceiling 7 - Far-Left | Twentieth Growl - 1:02.18
	await get_tree().create_timer(0.42).timeout
	makeSawblade(1030, 650, 1030, 600, 0.5, 0.5, 0) # Main Sawblade - 1:02.60
	makeSawblade(500, 380, 500, 380, 0, 2, 0) # Minor Sawblade Alpha - 1:02.60
	makeSawblade(650, 380, 650, 380, 0, 2, 0) # Minor Sawblade Beta - 1:02.60
	
	## Drop Phase 1
	await get_tree().create_timer(0.83).timeout
	makeSawblade(1030, 600, 120, 600, 3.34, 0.1, 0) # Main Sawblade 2 - 1:03.43
	makeSawblade(500, 380, 300, 350, 3.34, 0.5, 0) # Minor Sawblade Alpha 2 - 1:03.43
	makeSawblade(650, 380, 850, 350, 3.34, 0.5, 0) # Minor Sawblade Beta 2 - 1:03.43
	await get_tree().create_timer(3.75).timeout
	makeSawblade(300, 350, 500, 60, 0.32, 0.5, 0) # Minor Sawblade Alpha 3 - 1:07.18
	makeSawblade(850, 350, 650, 60, 0.32, 0.5, 0) # Minor Sawblade Beta 3 - 1:07.18
	await get_tree().create_timer(0.42).timeout
	makeSawblade(500, 60, 775, 600, 0.42, 0.5, 0) # Minor Sawblade Alpha 4 - 1:07.60
	makeSawblade(650, 60, 425, 600, 0.42, 0.5, 0) # Minor Sawblade Beta 4 - 1:07.60
	await get_tree().create_timer(0.83).timeout
	makeSawblade(775, 600, 45, 380, 0.73, 0.94, 0) # Minor Sawblade Alpha 5 - 1:08.43
	makeSawblade(425, 600, 1100, 380, 0.73, 0.94, 0) # Minor Sawblade Beta 5 - 1:08.43
	await get_tree().create_timer(0.73).timeout
	makeSawblade(0, 550, 45, 550, 0.5, 0.5, 0) # Main Sawblade 3 - 1:09.16
	## Drop Phase 2
	await get_tree().create_timer(0.94).timeout
	makeSawblade(45, 550, 45, 100, 3.34, 0.1, 0) # Main Sawblade 4 - 1:10.10
	makeSawblade(45, 380, 500, 100, 3.34, 0.5, 0) # Minor Sawblade Alpha 6 - 1:10.10
	makeSawblade(1100, 380, 650, 100, 3.34, 0.5, 0) # Minor Sawblade Beta 6 - 1:10.10
	await get_tree().create_timer(3.75).timeout
	makeSawblade(500, 100, 45, 325, 0.32, 0.5, 0) # Minor Sawblade Alpha 7 - 1:13.85
	await get_tree().create_timer(0.32).timeout
	makeSawblade(45, 325, 1100, 600, 0.42, 1.77, 0) # Minor Sawblade Alpha 8 - 1:14.27
	await get_tree().create_timer(0.83).timeout
	makeSawblade(650, 100, 650, 600, 0.42, 0.5, 0) # Minor Sawblade Beta 7 - 1:15.10
	await get_tree().create_timer(0.42).timeout
	makeSawblade(650, 600, 1100, 50, 0.31, 0.94, 0) # Minor Sawblade Beta 8 - 1:15.52
	await get_tree().create_timer(0.31).timeout
	makeSawblade(100, 0, 100, 50, 0.5, 0.5, 0) # Main Sawblade 5 - 1:15.83
	## Drop Phase 3
	await get_tree().create_timer(0.94).timeout
	makeSawblade(100, 50, 1050, 50, 3.34, 0.5, 0) # Main Sawblade 6 - 1:16.77
	makeSawblade(1100, 600, 500, 100, 3.34, 0.5, 0) # Minor Sawblade Alpha 9 - 1:16.77
	makeSawblade(1100, 50, 500, 550, 3.34, 0.5, 0) # Minor Sawblade Beta 9 - 1:16.77
	await get_tree().create_timer(3.75).timeout
	makeSawblade(500, 550, 100, 325, 0.31, 0.05, 0) # Minor Sawblade Beta 10 - 1:20.52
	makeSawblade(500, 100, 750, 600, 0.42, 0.05, 1.56) # Minor Sawblade Alpha 10 - 1:20.52
	await get_tree().create_timer(0.31).timeout
	makeSawblade(100, 325, 1050, 325, 0.32, 0.05, 0.1) # Minor Sawblade Beta 11 - 1:20.93
	await get_tree().create_timer(0.32).timeout
	makeSawblade(1050, 325, 650, 100, 0.63, 1, 0.1) # Minor Sawblade Beta 12 - 1:21.45
	await get_tree().create_timer(1.05).timeout
	makeSawblade(750, 600, 750, 50, 0.31, 0.05, 0.1) # Minor Sawblade Alpha 11 - 1:22.50
	await get_tree().create_timer(0.41).timeout
	makeSawblade(750, 50, 500, 600, 0.31, 0.1, 0.11) # Minor Sawblade Alpha 12 - 1:22.91
	makeSawblade(1150, 100, 1100, 100, 0.2, 0.3, 0) # Main Sawblade 7 - 1:22.91
	## Drop Phase 4
	await get_tree().create_timer(0.52).timeout
	makeSawblade(1100, 100, 1100, 550, 3.34, 0.1, 0) # Main Sawblade 8 - 1:23.43
	makeSawblade(500, 600, 850, 350, 3.34, 0.5, 0) # Minor Sawblade Alpha 13 - 1:23.43
	makeSawblade(650, 100, 300, 350, 3.34, 0.5, 0) # Minor Sawblade Beta 13 - 1:23.43
	await get_tree().create_timer(3.75).timeout
	makeSawblade(850, 350, 1050, 50, 0.32, 0.5, 0) # Minor Sawblade Alpha 14 - 1:27.18
	makeSawblade(300, 350, 100, 600, 0.32, 0.5, 0) # Minor Sawblade Beta 14 - 1:27.18
	await get_tree().create_timer(0.42).timeout
	makeSawblade(1050, 50, 1050, 600, 0.31, 0.5, 0) # Minor Sawblade Alpha 15 - 1:27.60
	makeSawblade(100, 600, 100, 50, 0.31, 0.5, 0) # Minor Sawblade Beta 15 - 1:27.60
	await get_tree().create_timer(0.42).timeout
	makeSawblade(1050, 600, 1150, 600, 0.31, 0.5, 0) # Minor Sawblade Alpha 16 - 1:28.02
	makeSawblade(100, 50, 0, 50, 0.31, 0.5, 0) # Minor Sawblade Beta 16 - 1:28.02
	
	# Phase 3 - Nightmares Ascend

func makeVortex(x: float, y: float, scaleX: float, scaleY: float, growDur: float, growRate: float, timeDelete: float) -> void:
	var vortex_instance = vortex_scene.instantiate()
	vortex_instance.position = Vector2(x, y)
	vortex_instance.scale = Vector2(scaleX, scaleY)
	vortex_instance.growDuration = growDur
	vortex_instance.growRate = growRate
	vortex_instance.timeDelete = timeDelete
	add_child(vortex_instance)

func makePellet(x: float, y: float, speed: float, angle: float) -> void:
	var pellet_instance = pellet_scene.instantiate()
	pellet_instance.position = Vector2(x, y)
	pellet_instance.speed = speed
	pellet_instance.angle = angle
	add_child(pellet_instance)

func makeFireball(x: float, y: float, speed: float, angle: float, delay: float) -> void:
	var fireball_instance = fireball_scene.instantiate()
	fireball_instance.position = Vector2(x, y)
	fireball_instance.speed = speed
	fireball_instance.angle = angle
	fireball_instance.delay = delay
	add_child(fireball_instance)

func makeSawblade(x: float, y: float, targetX: float, targetY: float, timeTarget: float, timeDelete: float, delay: float) -> void:
	var sawblade_instance = sawblade_scene.instantiate()
	sawblade_instance.position = Vector2(x, y)
	sawblade_instance.targetPos = Vector2(targetX, targetY)
	sawblade_instance.timeTarget = timeTarget
	sawblade_instance.timeDelete = timeDelete
	sawblade_instance.delay = delay
	add_child(sawblade_instance)

func makeGrenade(x: float, y: float, speedX: float, speedY: float) -> void:
	var grenade_instance = grenade_scene.instantiate()
	grenade_instance.position = Vector2(x, y)
	grenade_instance.speed = Vector2(speedX, speedY)
	# grenade_instance.explode = explode
	add_child(grenade_instance)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
