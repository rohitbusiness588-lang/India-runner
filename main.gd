doextends Node3D

var score := 0
var coins := 0
var game_over := false

func _ready():
    print("India Runner Started")

func _process(delta):
    if not game_over:
        score += int(delta * 10)

func add_coin():
    coins += 1

func restart_game():
    score = 0
    coins = 0
    game_over = false
    get_tree().reload_current_scene()
