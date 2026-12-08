extends Node

var sound_enabled := true
var music_enabled := true
var vibration_enabled := true
var language := "Hindi"

func toggle_sound():
    sound_enabled = not sound_enabled

func toggle_music():
    music_enabled = not music_enabled

func toggle_vibration():
    vibration_enabled = not vibration_enabled

func set_language(new_language: String):
    language = new_language
