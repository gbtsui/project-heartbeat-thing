extends Area2D

@export var targetPos = Vector2(0, 325)
var velocity = Vector2(0, 0)
@export var timeTarget : float
@export var timeDelete : float
@export var delay : float
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	await get_tree().create_timer(delay).timeout
	velocity = targetPos - position
	await get_tree().create_timer(timeTarget).timeout
	position = targetPos
	velocity = Vector2(0, 0)
	await get_tree().create_timer(timeDelete).timeout
	queue_free()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position += velocity * delta / timeTarget
