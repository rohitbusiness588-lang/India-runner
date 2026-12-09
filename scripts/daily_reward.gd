extends Node
# Server-authoritative daily claim. Never use the device clock to award coins.
func claim_reward() -> void:
    FirebaseClient.claim_daily_reward()
