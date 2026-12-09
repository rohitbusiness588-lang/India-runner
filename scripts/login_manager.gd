extends Node
# Thin compatibility layer. FirebaseClient performs actual online authentication.
func login_as_guest() -> void:
    FirebaseClient.sign_in_anonymously()

func login_with_email(email: String, password: String) -> void:
    FirebaseClient.sign_in_email(email, password)

func create_email_account(email: String, password: String) -> void:
    FirebaseClient.create_email_account(email, password)

func login_with_google_token(id_token: String) -> void:
    FirebaseClient.sign_in_with_google_id_token(id_token)

func logout() -> void:
    FirebaseClient.user_id = ""
    FirebaseClient.id_token = ""
    FirebaseClient.refresh_token = ""

func get_login_status() -> bool:
    return not FirebaseClient.user_id.is_empty()
