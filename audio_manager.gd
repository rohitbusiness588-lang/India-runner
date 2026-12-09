extends Node
var sound_enabled := true
var music_enabled := true
var master_volume := 1.0

func set_sound_enabled(value: bool) -> void:
    sound_enabled = value

func set_music_enabled(value: bool) -> void:
    music_enabled = value

func set_master_volume(value: float) -> void:
    master_volume = clampf(value, 0.0, 1.0)

func play_sound(player: AudioStreamPlayer, sound: AudioStream) -> void:
    if sound_enabled and sound != null:
        player.stream = sound
        player.volume_db = linear_to_db(master_volume)
        player.play()

func play_music(player: AudioStreamPlayer, music: AudioStream) -> void:
    if music_enabled and music != null:
        player.stream = music
        player.volume_db = linear_to_db(master_volume)
        player.play()

func stop_music(player: AudioStreamPlayer) -> void:
    if player != null:
        player.stop()
