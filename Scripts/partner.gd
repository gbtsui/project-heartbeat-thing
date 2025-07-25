extends CharacterBody2D

var canInteract : bool


func _physics_process(delta: float) -> void:
	if (Input.is_action_just_pressed("interact") and canInteract):
		print("Positivity Action Given! You hugged Lucy!")


func _on_area_2d_body_entered(body: Node2D) -> void:
	if (body.is_in_group("Player")):
		canInteract = true


func _on_area_2d_body_exited(body: Node2D) -> void:
	if (body.is_in_group("Player")):
		canInteract = false
