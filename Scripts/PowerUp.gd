extends Area3D

enum PowerType {
    SPEED_BOOST,
    SHIELD,
    SUPER_JUMP
}

@export var power_type: PowerType = PowerType.SPEED_BOOST
@export var boost_amount: float = 15.0
@export var boost_duration: float = 3.0

var collected := false

func _ready():
    body_entered.connect(_on_body_entered)

func _process(delta):
    rotate_y(delta * 1.5)

func _on_body_entered(body):
    if collected:
        return

    if not body.is_in_group("player_kart"):
        return

    collected = true

    match power_type:
        PowerType.SPEED_BOOST:
            if body.has_method("apply_speed_boost"):
                body.apply_speed_boost(boost_amount, boost_duration)

        PowerType.SHIELD:
            if body.has_method("activate_shield"):
                body.activate_shield(boost_duration)

        PowerType.SUPER_JUMP:
            if body.has_method("super_jump"):
                body.super_jump()

    queue_free()