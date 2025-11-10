extends Node2D

var velocity := Vector2(0, 0)
var acceleration := 450.0
var rotation_speed := 1.8 * PI
var friction := 0.85
@onready var animation := $AnimatedSprite2D


func _draw() -> void:
	draw_line(Vector2.ZERO, velocity.rotated(-rotation) / 3, Color.RED, 1)


func _process(delta: float) -> void:
	# Apply friction
	velocity *= pow(friction, delta)

	handle_input(delta)
		
	position += velocity * delta

	queue_redraw()


func handle_input(delta: float):
	if Input.is_action_pressed('thrust'):
		var direction = Vector2.from_angle(rotation)
		velocity += direction * acceleration * delta
		animation.play("thrust")
	else:
		animation.play("default")
	if Input.is_action_pressed('rotate_clockwise'):
		rotation += rotation_speed * delta
	if Input.is_action_pressed('rotate_counterclockwise'):
		rotation -= rotation_speed * delta
	if Input.is_action_just_pressed('shoot'):
		shoot()



func shoot():
	print('shot gun')
