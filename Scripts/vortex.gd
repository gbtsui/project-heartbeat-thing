extends Area2D

@export var growDuration : float = 3.0
@export var growRate : float = 0.5
@export var timeDelete : float

var elapsedTime : float = 0.0
var growing : bool = true
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	await get_tree().create_timer(timeDelete).timeout
	queue_free()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if (growing):
		elapsedTime += delta
		if (elapsedTime < growDuration):
			scale += Vector2(0.25, 0.25) * delta
		else:
			growing = false
