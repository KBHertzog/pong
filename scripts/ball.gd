extends CharacterBody2D

const VELOCITY = 320;
var xDir = 0;
var yDir = 0
@onready var collider_radius: float = $CollisionShape2D.shape.radius

func _draw() -> void:
	draw_circle(Vector2.ZERO, collider_radius, Color.WHITE);

func _ready() -> void:
	var THETA = randf_range(-2,2) * PI;
	xDir = VELOCITY * cos(THETA);
	VELOCITY * sin(THETA)

func _process(delta: float) -> void:
	position.x += delta * xDir;
	position.y += delta * yDir;
