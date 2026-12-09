extends Node

signal rewarded_result(success: bool, reward_amount: int)

# Install a Godot 4 compatible AdMob Android plugin before setting these IDs.
# Use Google's TEST unit IDs during development. Never test by clicking live ads.
const ADMOB_APP_ID := "PASTE_ADMOB_APP_ID"
const BANNER_AD_UNIT_ID := "PASTE_BANNER_AD_UNIT_ID"
const REWARDED_AD_UNIT_ID := "PASTE_REWARDED_AD_UNIT_ID"

var plugin = null
var rewarded_is_showing := false

func _ready() -> void:
    if Engine.has_singleton("AdMob"):
        plugin = Engine.get_singleton("AdMob")
        _connect_plugin_signals()

func is_available() -> bool:
    return plugin != null and not REWARDED_AD_UNIT_ID.begins_with("PASTE_")

func _connect_plugin_signals() -> void:
    # Signal names and methods vary by plugin release. Adapt this bridge to the
    # exact installed plugin version; do not treat client reward callbacks as currency.
    if plugin.has_signal("rewarded_ad_user_earned_reward"):
        plugin.connect("rewarded_ad_user_earned_reward", _on_client_reward_signal)

func show_banner() -> void:
    if plugin == null or BANNER_AD_UNIT_ID.begins_with("PASTE_"):
        return
    if plugin.has_method("load_banner"):
        plugin.call("load_banner", BANNER_AD_UNIT_ID)

func hide_banner() -> void:
    if plugin != null and plugin.has_method("hide_banner"):
        plugin.call("hide_banner")

func show_rewarded_ad() -> void:
    if not is_available() or rewarded_is_showing:
        rewarded_result.emit(false, 0)
        return
    rewarded_is_showing = true
    if plugin.has_method("load_rewarded_ad"):
        plugin.call("load_rewarded_ad", REWARDED_AD_UNIT_ID)
    elif plugin.has_method("show_rewarded_ad"):
        plugin.call("show_rewarded_ad")
    else:
        rewarded_is_showing = false
        rewarded_result.emit(false, 0)

func _on_client_reward_signal(_reward = null) -> void:
    # SECURITY: never credit coins here. AdMob SSV -> Cloud Function verifies
    # the signed callback and performs the one-time reward transaction.
    rewarded_is_showing = false
