extends Node

signal score_changed(value)
signal coins_changed(value)
signal game_over

var score := 0
var coins := 0
var is_game_over := false

func add_score(amount: int) -> void:
    if is_game_over:
        return

    score += amount
    score_changed.emit(score)

func add_coins(amount: int) -> void:
    if is_game_over:
        return

    coins += amount
    coins_changed.emit(coins)

func finish_game() -> void:
    if is_game_over:
        return

    is_game_over = true
    game_over.emit()

func reset_game() -> void:
    score = 0
    coins = 0
    is_game_over = false
    score_changed.emit(score)
    coins_changed.emit(coins)
