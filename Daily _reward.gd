extends Node

const REWARD_COINS := 100
const REWARD_INTERVAL := 86400

func can_claim(last_claim_time: int) -> bool:
    return Time.get_unix_time_from_system() - last_claim_time >= REWARD_INTERVAL

func claim_reward(last_claim_time: int) -> Dictionary:
    if can_claim(last_claim_time):
        return {
            "success": true,
            "coins": REWARD_COINS,
            "claim_time": Time.get_unix_time_from_system()
        }

    return {
        "success": false,
        "coins": 0,
        "claim_time": last_claim_time
    }
