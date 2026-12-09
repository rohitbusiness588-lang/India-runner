extends Node

signal score_changed(value: int)
signal coins_changed(value: int)
signal game_over

var score: int = 0
var run_coins: int = 0
var is_game_over: bool = false
var distance_accumulator: float = 0.0

func reset_run() -> void:
    score = 0
    run_coins = 0
    is_game_over = false
    distance_accumulator = 0.0
    score_changed.emit(score)
    coins_changed.emit(run_coins)

func tick(delta: float) -> void:
    if is_game_over:
        return
    distance_accumulator += delta * 10.0
    var next_score := int(distance_accumulator)
    if next_score != score:
        score = next_score
        score_changed.emit(score)

func add_run_coin(amount: int = 1) -> void:
    if is_game_over or amount <= 0:
        return
    run_coins += amount
    coins_changed.emit(run_coins)

func finish_run() -> void:
    if is_game_over:
        return
    is_game_over = true
    game_over.emit()
