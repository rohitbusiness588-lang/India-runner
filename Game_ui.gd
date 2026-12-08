extends CanvasLayer

@onready var score_label = $ScoreLabel
@onready var coins_label = $CoinsLabel
@onready var game_over_label = $GameOverLabel

func update_score(value):
    score_label.text = "Score: " + str(value)

func update_coins(value):
    coins_label.text = "Coins: " + str(value)

func show_game_over():
    game_over_label.visible = true
