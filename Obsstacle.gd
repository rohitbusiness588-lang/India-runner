extends StaticBody3D

@export var move_speed := 8.0

func _process(delta):
    position.z += move_speed * delta

    if position.z > 10:
        queue_free()
