extends Node

var rewarded_ad_ready := false
var banner_enabled := true

func is_rewarded_ad_ready() -> bool:
    return rewarded_ad_ready

func show_rewarded_ad() -> void:
    if not rewarded_ad_ready:
        print("Rewarded ad is not ready")
        return

    print("Rewarded ad requested")

func show_banner() -> void:
    if banner_enabled:
        print("Banner ad requested")

func hide_banner() -> void:
    print("Banner ad hidden")

func on_rewarded_ad_completed() -> void:
    print("Ad completed. Server validation is still required.")
