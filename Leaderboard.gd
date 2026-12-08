extends Node

var leaderboard_data: Array = []

func set_leaderboard(data: Array) -> void:
    leaderboard_data = data

func get_leaderboard() -> Array:
    return leaderboard_data

func get_player_rank(player_id: String) -> int:
    for i in range(leaderboard_data.size()):
        if str(leaderboard_data[i].get("id", "")) == player_id:
            return i + 1

    return -1

func sort_leaderboard() -> void:
    leaderboard_data.sort_custom(
        func(a, b):
            return int(a.get("high_score", 0)) > int(b.get("high_score", 0))
    )
