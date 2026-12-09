extends Node
var sound_enabled := true
var music_enabled := true
var vibration_enabled := true
var language := "Hindi"

func toggle_sound() -> void:
    sound_enabled = not sound_enabled

func toggle_music() -> void:
    music_enabled = not music_enabled

func toggle_vibration() -> void:
    vibration_enabled = not vibration_enabled

func set_language(new_language: String) -> void:
    language = new_language
