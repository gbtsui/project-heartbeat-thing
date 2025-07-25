extends Area2D

@onready var explosion_scene = preload("res://Scenes/explosion.tscn")

@export var speed : Vector2
var explodeTimer = 0.84
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	await get_tree().create_timer(explodeTimer).timeout
	var explosion_instance = explosion_scene.instantiate()
	explosion_instance.position = position
	get_parent().add_child(explosion_instance)
	print(explosion_instance.position)
	queue_free()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position += speed
	speed.y += 0.05
