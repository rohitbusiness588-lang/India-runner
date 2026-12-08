extends Area3D

@export var coin_value := 1

func _ready():
    body_entered.connect(_on_body_entered)

func _on_body_entered(body):
    if body.has_method("collect_coin"):
        body.collect_coin()
        queue_free()

func _process(delta):
    rotate_y(3.0 * delta)
