extends CharacterBody3D

signal hit_obstacle

const LANE_DISTANCE := 2.4
const RUN_SPEED := 11.0
const JUMP_VELOCITY := 8.0
const GRAVITY := 22.0
const SLIDE_TIME := 0.65

var lane: int = 1
var sliding: bool = false
var slide_left: float = 0.0
var start_height: float = 1.0
var touch_start := Vector2.ZERO

@onready var body_mesh: MeshInstance3D = $BodyMesh
@onready var collider: CollisionShape3D = $CollisionShape3D

func _ready() -> void:
    add_to_group("player")
    start_height = position.y

func _physics_process(delta: float) -> void:
    if GameState.is_game_over:
        velocity = Vector3.ZERO
        return
    velocity.z = 0.0
    if not is_on_floor():
        velocity.y -= GRAVITY * delta
    elif Input.is_action_just_pressed("ui_accept"):
        velocity.y = JUMP_VELOCITY
    if Input.is_action_just_pressed("ui_left"):
        change_lane(-1)
    if Input.is_action_just_pressed("ui_right"):
        change_lane(1)
    if sliding:
        slide_left -= delta
        if slide_left <= 0.0:
            _set_sliding(false)
    position.x = move_toward(position.x, float(lane - 1) * LANE_DISTANCE, delta * 12.0)
    move_and_slide()

func _unhandled_input(event: InputEvent) -> void:
    if event is InputEventScreenTouch:
        if event.pressed:
            touch_start = event.position
        else:
            var delta_pos: Vector2 = event.position - touch_start
            if delta_pos.length() < 45.0:
                return
            if absf(delta_pos.x) > absf(delta_pos.y):
                change_lane(1 if delta_pos.x > 0.0 else -1)
            elif delta_pos.y < 0.0:
                if is_on_floor():
                    velocity.y = JUMP_VELOCITY
            else:
                _set_sliding(true)
    elif event is InputEventKey and event.pressed and not event.echo:
        if event.keycode == KEY_DOWN:
            _set_sliding(true)

func change_lane(direction: int) -> void:
    lane = clampi(lane + direction, 0, 2)

func _set_sliding(value: bool) -> void:
    sliding = value
    slide_left = SLIDE_TIME if value else 0.0
    body_mesh.scale.y = 0.48 if value else 1.0
    collider.shape.height = 0.9 if value else 1.8
    collider.position.y = 0.45 if value else 0.9

func collect_coin() -> void:
    GameState.add_run_coin(1)

func crash() -> void:
    hit_obstacle.emit()
    GameState.finish_run()
