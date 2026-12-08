extends Node

var current_world := "Agra"

var worlds := [
    "Agra",
    "Delhi",
    "Mumbai",
    "Varanasi"
]

func get_worlds() -> Array:
    return worlds

func set_world(world_name: String) -> bool:
    if world_name in worlds:
        current_world = world_name
        return true

    return false

func get_current_world() -> String:
    return current_world
