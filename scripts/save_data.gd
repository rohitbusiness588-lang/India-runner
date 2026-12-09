extends Node
var player_data := {"player_name": "Player", "coins": 0, "high_score": 0}

func save_game() -> void:
    var file := FileAccess.open("user://player_data.json", FileAccess.WRITE)
    if file == null:
        push_error("Could not save local player data")
        return
    file.store_string(JSON.stringify(player_data))
    file.close()

func load_game() -> void:
    if not FileAccess.file_exists("user://player_data.json"):
        return
    var file := FileAccess.open("user://player_data.json", FileAccess.READ)
    if file == null:
        return
    var parsed = JSON.parse_string(file.get_as_text())
    file.close()
    if parsed is Dictionary:
        player_data = parsed
