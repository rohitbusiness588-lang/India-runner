extends Node

var is_logged_in := false
var player_id := ""
var player_name := "Guest"

func login_as_guest() -> void:
    player_id = "guest_" + str(randi())
    player_name = "Guest"
    is_logged_in = true
    print("Guest login successful")

func logout() -> void:
    is_logged_in = false
    player_id = ""
    player_name = "Guest"

func set_player_profile(id: String, name: String) -> void:
    player_id = id
    player_name = name
    is_logged_in = true

func get_login_status() -> bool:
    return is_logged_in
