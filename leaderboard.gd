extends Node
signal leaderboard_received(entries: Array)

func refresh() -> void:
    FirebaseClient.fetch_leaderboard()

func submit_score(score: int) -> void:
    FirebaseClient.submit_score(score)
