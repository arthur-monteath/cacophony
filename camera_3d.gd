extends Camera3D


@export var speed: float = 5.0

func _process(delta):
	var direction: Vector2 = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	
	position += Vector3(direction.x, 0.0, direction.y) * speed * delta
