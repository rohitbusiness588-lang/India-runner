extends Node3D

@export var obstacle_scene: PackedScene
@export var spawn_interval := 2.0
@export var spawn_distance := -40.0

var timer := 0.0

func _process(delta: float) -> void:
    timer += delta

    if timer >= spawn_interval:
        timer = 0.0
        spawn_obstacle()

func spawn_obstacle() -> void:
    if obstacle_scene == null:
        return

    var obstacle = obstacle_scene.instantiate()
    add_child(obstacle)

    var lane := randi_range(0, 2)
    var x_position := (lane - 1) * 2.5

    obstacle.position = Vector3(x_position, 0.5, spawn_distance)
