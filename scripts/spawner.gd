extends Node3D

const OBSTACLE_SCENE: PackedScene = preload("res://scenes/obstacle.tscn")
const COIN_SCENE: PackedScene = preload("res://scenes/coin.tscn")
var obstacle_timer := 0.0
var coin_timer := 0.0

func _process(delta: float) -> void:
    if GameState.is_game_over:
        return
    obstacle_timer += delta
    coin_timer += delta
    if obstacle_timer >= 1.65:
        obstacle_timer = 0.0
        _spawn_obstacle()
    if coin_timer >= 2.2:
        coin_timer = 0.0
        _spawn_coin_line()

func _spawn_obstacle() -> void:
    var obstacle := OBSTACLE_SCENE.instantiate()
    add_child(obstacle)
    var lane := randi_range(0, 2)
    obstacle.position = Vector3((lane - 1) * 2.4, 0.8, -42.0)

func _spawn_coin_line() -> void:
    var lane := randi_range(0, 2)
    for i in range(5):
        var coin := COIN_SCENE.instantiate()
        add_child(coin)
        coin.position = Vector3((lane - 1) * 2.4, 1.2, -25.0 - i * 2.0)
