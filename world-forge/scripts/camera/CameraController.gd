class_name CameraController
extends Camera2D

@export var move_speed := 800.0
@export var zoom_speed := 0.1
@export var min_zoom := 0.5
@export var max_zoom := 4.0

func _process(delta):

	var direction := Vector2.ZERO

	if Input.is_action_pressed("ui_right"):
		direction.x += 1

	if Input.is_action_pressed("ui_left"):
		direction.x -= 1

	if Input.is_action_pressed("ui_down"):
		direction.y += 1

	if Input.is_action_pressed("ui_up"):
		direction.y -= 1

	if direction != Vector2.ZERO:
		position += direction.normalized() * move_speed * delta

func _unhandled_input(event):

	if event.is_action_pressed("wheel_up"):
		zoom *= (1.0 - zoom_speed)

	if event.is_action_pressed("wheel_down"):
		zoom *= (1.0 + zoom_speed)

	zoom.x = clamp(zoom.x, min_zoom, max_zoom)
	zoom.y = clamp(zoom.y, min_zoom, max_zoom)
