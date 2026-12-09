extends Area3D

@export var move_speed: float = 11.0

func _ready() -> void:
    body_entered.connect(_on_body_entered)

func _process(delta: float) -> void:
    if GameState.is_game_over:
        return
    position.z += move_speed * delta
    if position.z > 12.0:
        queue_free()

func _on_body_entered(body: Node3D) -> void:
    if body.is_in_group("player"):
        body.crash()
