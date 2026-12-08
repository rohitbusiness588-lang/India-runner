extends Node

signal swipe_left
signal swipe_right
signal swipe_up
signal swipe_down

var touch_start := Vector2.ZERO
var minimum_swipe_distance := 50.0

func _input(event):
    if event is InputEventScreenTouch:
        if event.pressed:
            touch_start = event.position
        else:
            var movement = event.position - touch_start

            if movement.length() < minimum_swipe_distance:
                return

            if abs(movement.x) > abs(movement.y):
                if movement.x > 0:
                    swipe_right.emit()
                else:
                    swipe_left.emit()
            else:
                if movement.y < 0:
                    swipe_up.emit()
                else:
                    swipe_down.emit()
