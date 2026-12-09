extends Node

signal auth_changed(user_id: String, id_token: String)
signal request_finished(action: String, success: bool, data: Dictionary)

# Fill these from Firebase Console. API key is a public client identifier, not a server secret.
const FIREBASE_API_KEY := "PASTE_FIREBASE_WEB_API_KEY"
const FUNCTIONS_BASE_URL := "https://REGION-PROJECT_ID.cloudfunctions.net"
const FIRESTORE_PROJECT_ID := "PASTE_FIREBASE_PROJECT_ID"

var user_id := ""
var id_token := ""
var refresh_token := ""
var app_check_token := ""
var _http: HTTPRequest

func _ready() -> void:
    _http = HTTPRequest.new()
    add_child(_http)
    _http.request_completed.connect(_on_request_completed)

func is_configured() -> bool:
    return not FIREBASE_API_KEY.begins_with("PASTE_") and not FUNCTIONS_BASE_URL.contains("REGION-PROJECT_ID")

func sign_in_anonymously() -> void:
    _post_auth("accounts:signUp", {"returnSecureToken": true}, "anonymous_login")

func sign_in_email(email: String, password: String) -> void:
    _post_auth("accounts:signInWithPassword", {
        "email": email, "password": password, "returnSecureToken": true
    }, "email_login")

func create_email_account(email: String, password: String) -> void:
    _post_auth("accounts:signUp", {
        "email": email, "password": password, "returnSecureToken": true
    }, "email_signup")

func sign_in_with_google_id_token(google_id_token: String) -> void:
    if google_id_token.is_empty():
        request_finished.emit("google_login", false, {"error": "Missing Google ID token"})
        return
    _post_auth("accounts:signInWithIdp", {
        "postBody": "id_token=%s&providerId=google.com" % google_id_token.uri_encode(),
        "requestUri": "http://localhost",
        "returnIdpCredential": true,
        "returnSecureToken": true
    }, "google_login")

func _post_auth(endpoint: String, body: Dictionary, action: String) -> void:
    if not is_configured():
        request_finished.emit(action, false, {"error": "Firebase config missing"})
        return
    var url := "https://identitytoolkit.googleapis.com/v1/%s?key=%s" % [endpoint, FIREBASE_API_KEY]
    _send(url, HTTPClient.METHOD_POST, ["Content-Type: application/json"], JSON.stringify(body), action)

func submit_score(score: int) -> void:
    _call_function("submitScore", {"score": maxi(score, 0)}, "submit_score")

func fetch_leaderboard() -> void:
    _call_function("getLeaderboard", {}, "leaderboard")

func claim_daily_reward() -> void:
    _call_function("claimDailyReward", {}, "daily_reward")

func _call_function(function_name: String, payload: Dictionary, action: String) -> void:
    if id_token.is_empty():
        request_finished.emit(action, false, {"error": "Login required"})
        return
    var url := "%s/%s" % [FUNCTIONS_BASE_URL, function_name]
    var headers := ["Content-Type: application/json", "Authorization: Bearer " + id_token]
    _send(url, HTTPClient.METHOD_POST, headers, JSON.stringify({"data": payload}), action)

func _send(url: String, method: int, headers: Array, body: String, action: String) -> void:
    if _http.get_http_client_status() == HTTPClient.STATUS_REQUESTING:
        request_finished.emit(action, false, {"error": "Another request is in progress"})
        return
    _pending_action = action
    var err := _http.request(url, PackedStringArray(headers), method, body)
    if err != OK:
        request_finished.emit(action, false, {"error": "HTTP request error %d" % err})

var _pending_action := ""

func _on_request_completed(result: int, response_code: int, _headers: PackedStringArray, body: PackedByteArray) -> void:
    var parsed = JSON.parse_string(body.get_string_from_utf8())
    var data: Dictionary = parsed if parsed is Dictionary else {"raw": body.get_string_from_utf8()}
    var action := _pending_action
    _pending_action = ""
    if response_code >= 200 and response_code < 300 and result == HTTPRequest.RESULT_SUCCESS:
        if action in ["anonymous_login", "email_login", "email_signup", "google_login"]:
            user_id = str(data.get("localId", ""))
            id_token = str(data.get("idToken", ""))
            refresh_token = str(data.get("refreshToken", ""))
            auth_changed.emit(user_id, id_token)
        elif data.has("result") and data["result"] is Dictionary:
            data = data["result"]
        request_finished.emit(action, true, data)
    else:
        request_finished.emit(action, false, data)
