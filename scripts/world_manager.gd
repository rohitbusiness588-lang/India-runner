extends Node
var current_world := "Agra"
var worlds := ["Agra", "Delhi", "Mumbai", "Varanasi"]

func get_worlds() -> Array:
    return worlds.duplicate()

func set_world(world_name: String) -> bool:
    if world_name not in worlds:
        return false
    current_world = world_name
    return true

func get_current_world() -> String:
    return current_world
