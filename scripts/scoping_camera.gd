extends Camera3D
@export var sensitivity = 0.005

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func _input(event):
	if event is InputEventMouse:
		rotation.y -= event.relative.x * sensitivity
		rotation.x -= event.relative.y * sensitivity
		rotation.x = clamp(rotation.x, deg_to_rad(-90), deg_to_rad(90))	
		
func _physics_process(delta: float) -> void:
	if self.is_current():
		if Input.is_action_pressed("right"):
			position.x += 1
		
		if Input.is_action_pressed("left"):
			position.x -= 1
		
		if Input.is_action_pressed("down"):
			position.z += 1
		
		if Input.is_action_pressed("up"):
			position.z -= 1			
	elif !self.is_current():
		return
