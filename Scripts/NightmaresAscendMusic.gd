extends AudioStreamPlayer2D

@export var audioStart : float
@export var offset : float
var audioTimer : float
var audioPlaying : bool
var playerDead : bool
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	audioTimer = audioStart
	audioPlaying = false
	playerDead = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if (audioTimer >= 0):
		audioTimer -= delta
	if (audioTimer <= 0 and audioPlaying == false):
		play(offset)
		audioPlaying = true
		if (playerDead == true):
			stop()
