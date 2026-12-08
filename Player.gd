extends CharacterBody3D

const LANE_DISTANCE := 2.5
const RUN_SPEED := 8.0
const JUMP_FORCE := 7.0
const GRAVITY := 20.0

var lane := 1
var coins := 0
var is_sliding := false

func _physics_process(delta):
    velocity.z = -RUN_SPEED

    if not is_on_floor():
        velocity.y -= GRAVITY * delta

    if Input.is_action_just_pressed("ui_left"):
        change_lane(-1)

    if Input.is_action_just_pressed("ui_right"):
        change_lane(1)

    if Input.is_action_just_pressed("ui_accept") and is_on_floor():
        velocity.y = JUMP_FORCE

    position.x = lerp(position.x, (lane - 1) * LANE_DISTANCE, delta * 10.0)
    move_and_slide()

func change_lane(direction):
    lane = clampi(lane + direction, 0, 2)

func collect_coin():
    coins += 1
