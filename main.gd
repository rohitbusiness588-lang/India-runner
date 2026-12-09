extends Node3D

@onready var player: CharacterBody3D = $Player
@onready var score_label: Label = $HUD/ScoreLabel
@onready var coins_label: Label = $HUD/CoinsLabel
@onready var status_label: Label = $HUD/StatusLabel
@onready var restart_button: Button = $HUD/RestartButton
@onready var spawner: Node3D = $Spawner
@onready var online_status: Label = $HUD/OnlineStatusLabel
@onready var guest_button: Button = $HUD/GuestLoginButton
@onready var daily_button: Button = $HUD/DailyRewardButton
@onready var leaderboard_button: Button = $HUD/LeaderboardButton

func _ready() -> void:
    randomize()
    GameState.reset_run()
    GameState.score_changed.connect(_on_score_changed)
    GameState.coins_changed.connect(_on_coins_changed)
    GameState.game_over.connect(_on_game_over)
    restart_button.pressed.connect(_restart)
    guest_button.pressed.connect(_guest_login)
    daily_button.pressed.connect(_claim_daily)
    leaderboard_button.pressed.connect(_show_leaderboard)
    FirebaseClient.auth_changed.connect(_on_auth_changed)
    FirebaseClient.request_finished.connect(_on_firebase_result)
    restart_button.visible = false
    AdsManager.show_banner()
    status_label.text = "AGRA • INDIA RUNNER"

func _process(delta: float) -> void:
    GameState.tick(delta)

func _on_score_changed(value: int) -> void:
    score_label.text = "स्कोर: %d" % value

func _on_coins_changed(value: int) -> void:
    coins_label.text = "इस दौड़ के सिक्के: %d" % value

func _on_game_over() -> void:
    status_label.text = "GAME OVER  •  स्कोर %d" % GameState.score
    restart_button.visible = true
    if not FirebaseClient.user_id.is_empty():
        FirebaseClient.submit_score(GameState.score)
    # Run coins remain local until a verified backend economy endpoint is configured.

func _restart() -> void:
    get_tree().reload_current_scene()


func _guest_login() -> void:
    FirebaseClient.sign_in_anonymously()

func _claim_daily() -> void:
    FirebaseClient.claim_daily_reward()

func _show_leaderboard() -> void:
    FirebaseClient.fetch_leaderboard()

func _on_auth_changed(uid: String, _token: String) -> void:
    online_status.text = "ऑनलाइन जुड़ा: " + uid.substr(0, 10)

func _on_firebase_result(action: String, success: bool, data: Dictionary) -> void:
    if not success:
        online_status.text = "ऑनलाइन त्रुटि: " + str(data.get("error", data.get("message", "जाँचें")))
        return
    if action == "daily_reward":
        if bool(data.get("success", false)):
            online_status.text = "Daily Reward मिला: 100 Coins"
        else:
            online_status.text = "Daily Reward बाद में मिलेगा"
    elif action == "leaderboard":
        var entries: Array = data.get("entries", [])
        online_status.text = "Leaderboard: %d खिलाड़ी" % entries.size()
    elif action == "submit_score":
        online_status.text = "स्कोर ऑनलाइन सेव हो गया"
