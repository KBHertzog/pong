extends CharacterBody2D

const ACCELERATION_RATE: float = 1.1
const STARTING_VELOCITY: float = 320
const MAX_VELOCITY: float = 1024.0
var speed: float = STARTING_VELOCITY;
var direction: Vector2 = Vector2(0,0)
@onready var collider_radius: float = $CollisionShape2D.shape.radius

func _draw() -> void:
	draw_circle(Vector2.ZERO, collider_radius, Color.WHITE);

func _ready() -> void:
	direction = Vector2(randf_range(-1,1),randf_range(-1,1)).normalized()

func _physics_process(delta: float) -> void:
	var movement = direction * speed * delta;
	
	var collision = move_and_collide(movement)
	
	if collision:
		direction = direction.bounce(collision.get_normal())
		speed = minf(speed*ACCELERATION_RATE, MAX_VELOCITY)
