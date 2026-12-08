extends Node3D

@export var coin_scene: PackedScene
@export var spawn_interval := 1.5
@export var spawn_distance := -35.0

var timer := 0.0

func _process(delta: float) -> void:
    timer += delta

    if timer >= spawn_interval:
        timer = 0.0
        spawn_coin_line()

func spawn_coin_line() -> void:
    if coin_scene == null:
        return

    var lane := randi_range(0, 2)
    var x_position := (lane - 1) * 2.5

    for i in range(5):
        var coin = coin_scene.instantiate()
        add_child(coin)
        coin.position = Vector3(
            x_position,
            1.0,
            spawn_distance - (i * 2.5)
        )
