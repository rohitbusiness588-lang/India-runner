extends Node
var missions := {
    "collect_10_coins": {"title": "10 सिक्के इकट्ठा करो", "target": 10, "progress": 0, "reward": 50, "completed": false},
    "score_1000": {"title": "1000 स्कोर बनाओ", "target": 1000, "progress": 0, "reward": 100, "completed": false}
}

func add_progress(mission_id: String, amount: int) -> void:
    if not missions.has(mission_id):
        return
    var mission: Dictionary = missions[mission_id]
    if mission["completed"]:
        return
    mission["progress"] = mini(mission["progress"] + amount, mission["target"])
    mission["completed"] = mission["progress"] >= mission["target"]
    missions[mission_id] = mission

func get_missions() -> Dictionary:
    return missions.duplicate(true)

func claim_reward(mission_id: String) -> int:
    if not missions.has(mission_id):
        return 0
    var mission: Dictionary = missions[mission_id]
    if not mission["completed"]:
        return 0
    var reward: int = mission["reward"]
    missions.erase(mission_id)
    return reward
