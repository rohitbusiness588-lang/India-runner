extends Node

var selected_character := "default"

var characters := {
    "default": {
        "name": "Runner",
        "price": 0,
        "unlocked": true
    },
    "police": {
        "name": "Police Runner",
        "price": 2000,
        "unlocked": false
    },
    "cricketer": {
        "name": "Cricket Runner",
        "price": 5000,
        "unlocked": false
    },
    "royal": {
        "name": "Royal Runner",
        "price": 10000,
        "unlocked": false
    }
}

func get_characters() -> Dictionary:
    return characters

func select_character(character_id: String) -> bool:
    if not characters.has(character_id):
        return false

    if not characters[character_id]["unlocked"]:
        return false

    selected_character = character_id
    return true

func unlock_character(character_id: String, player_coins: int) -> int:
    if not characters.has(character_id):
        return -1

    if characters[character_id]["unlocked"]:
        return player_coins

    var price: int = characters[character_id]["price"]

    if player_coins < price:
        return -1

    characters[character_id]["unlocked"] = true
    return player_coins - price
