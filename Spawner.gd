extends Node3D

@export var obstacle_scene: PackedScene
@export var coin_scene: PackedScene

func _ready():
    randomize()

func spawn_obstacle():
    if obstacle_scene:
        var obstacle = obstacle_scene.instantiate()
        add_child(obstacle)
        obstacle.position = Vector3(randf_range(-2.5, 2.5), 0, -40)

func spawn_coin():
    if coin_scene:
        var coin = coin_scene.instantiate()
        add_child(coin)
        coin.position = Vector3(randf_range(-2.5, 2.5), 1, -40)
