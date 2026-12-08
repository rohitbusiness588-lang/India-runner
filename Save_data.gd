extends Node

var player_data := {
    "player_name": "Player",
    "coins": 0,
    "high_score": 0,
    "last_daily_reward": 0
}

func save_game():
    var file = FileAccess.open("user://player_data.json", FileAccess.WRITE)
    file.store_string(JSON.stringify(player_data))
    file.close()

func load_game():
    if not FileAccess.file_exists("user://player_data.json"):
        return

    var file = FileAccess.open("user://player_data.json", FileAccess.READ)
    var data = JSON.parse_string(file.get_as_text())
    file.close()

    if data is Dictionary:
        player_data = data
