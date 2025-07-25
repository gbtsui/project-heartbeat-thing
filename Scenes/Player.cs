using Godot;
using System;

public partial class Player : RigidBody2D
{
	public float movementSpeed = 10;
	// Called when the node enters the scene tree for the first time.
	public override void _Ready()
	{
	}

	// Called every frame. 'delta' is the elapsed time since the previous frame.
	public override void _Process(double delta)
	{
		if (Input.IsActionPressed("left"))
		{
			Position = new Vector2(Position.X + -10, Position.Y);
		}

		if (Input.IsActionPressed("right"))
		{

		}
	}
}
