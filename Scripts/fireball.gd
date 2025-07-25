extends Area2D

@export var angle = 0
var velocity = Vector2(0, 0)
@export var speed = 0
@export var delay : float
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	await get_tree().create_timer(delay).timeout
	velocity = Vector2(speed * cos(deg_to_rad(-angle)), speed * sin(deg_to_rad(-angle)))
	rotation = deg_to_rad(-angle)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position += velocity


func _on_area_entered(area: Area2D) -> void:
	if (area.is_in_group("Attacks")):
		velocity *= -1
		rotation += deg_to_rad(180)
