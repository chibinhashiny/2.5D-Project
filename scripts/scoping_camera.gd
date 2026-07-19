extends Camera3D

@export var mouse_sensitivity := 0.003
@export var move_speed := 10.0
@export var sprint_speed := 20.0

var rotation_x := 0.0
var rotation_y := 0.0

func _ready():
	pass
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)

func _input(event):
	if event is InputEventMouseMotion:
		rotation_y -= event.relative.x * mouse_sensitivity
		rotation_x -= event.relative.y * mouse_sensitivity

		rotation.x = rotation_x
		rotation.y = rotation_y

	if event.is_action_pressed("ui_cancel"):
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)

func _process(delta):
	var input_dir := Vector3.ZERO

	if Input.is_key_pressed(KEY_W):
		input_dir -= transform.basis.z

	if Input.is_key_pressed(KEY_S):
		input_dir += transform.basis.z

	if Input.is_key_pressed(KEY_A):
		input_dir -= transform.basis.x

	if Input.is_key_pressed(KEY_D):
		input_dir += transform.basis.x

	if Input.is_key_pressed(KEY_Q):
		input_dir -= transform.basis.y

	if Input.is_key_pressed(KEY_E):
		input_dir += transform.basis.y

	if input_dir != Vector3.ZERO:
		input_dir = input_dir.normalized()

	var speed = move_speed

	if Input.is_key_pressed(KEY_SHIFT):
		speed = sprint_speed

	position += input_dir * speed * delta
