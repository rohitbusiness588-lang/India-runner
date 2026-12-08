extends Node

var player_coins := 0

var items := {
    "silver": 5000,
    "gold": 15000,
    "diamond": 50000,
    "hoverboard": 3000,
    "shoes": 1500
}

func buy_item(item_name: String) -> bool:
    if not items.has(item_name):
        return false

    var price: int = items[item_name]

    if player_coins >= price:
        player_coins -= price
        return true

    return false

func add_coins(amount: int):
    player_coins += amount
