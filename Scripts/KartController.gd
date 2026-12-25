extends CharacterBody3D

@export var acceleration: float = 22.0
@export var max_speed: float = 35.0
@export var reverse_speed: float = 12.0
@export var braking_power: float = 35.0
@export var steering_speed: float = 2.5
@export var drift_strength: float = 1.8
@export var jump_force: float = 10.0
@export var gravity: float = 24.0

var current_speed: float = 0.0
var drifting: bool = false
var jump_requested: bool = false

var boost_timer: float = 0.0
var shield_timer: float = 0.0
var boost_amount: float = 0.0

func _ready():
    add_to_group("player_kart")

func _physics_process(delta):
    var accelerate_input = Input.get_action_strength("accelerate")
    var brake_input = Input.get_action_strength("brake")
    var left_input = Input.get_action_strength("steer_left")
    var right_input = Input.get_action_strength("steer_right")

    if accelerate_input > 0:
        current_speed += acceleration * delta
    elif brake_input > 0:
        current_speed -= braking_power * delta
    else:
        current_speed = move_toward(current_speed, 0.0, 8.0 * delta)

    if boost_timer > 0:
        boost_timer -= delta
    if shield_timer > 0:
        shield_timer -= delta

    current_speed = clamp(current_speed, -reverse_speed, max_speed + boost_amount)

    var steering = right_input - left_input
    drifting = Input.is_action_pressed("drift")

    var turn_power = steering_speed
    if drifting:
        turn_power *= drift_strength

    if abs(current_speed) > 0.5:
        rotate_y(-steering * turn_power * delta)

    var forward = -global_transform.basis.z
    velocity.x = forward.x * current_speed
    velocity.z = forward.z * current_speed

    if not is_on_floor():
        velocity.y -= gravity * delta
    elif jump_requested:
        velocity.y = jump_force
        jump_requested = false

    move_and_slide()

func jump():
    jump_requested = true

func apply_speed_boost(amount: float, duration: float):
    boost_amount = amount
    boost_timer = duration

func activate_shield(duration: float):
    shield_timer = duration

func super_jump():
    jump_requested = true
    jump_force = 18.0

func reset_speed():
    current_speed = 0.0