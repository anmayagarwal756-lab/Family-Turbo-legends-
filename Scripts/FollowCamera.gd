extends Camera3D

@export var target: Node3D
@export var follow_distance: float = 9.0
@export var follow_height: float = 4.5
@export var smooth_speed: float = 5.0

func _physics_process(delta):
    if target == null:
        return

    var desired_position = target.global_position
    desired_position += target.global_transform.basis.z * follow_distance
    desired_position.y += follow_height

    global_position = global_position.lerp(
        desired_position,
        smooth_speed * delta
    )

    look_at(target.global_position + Vector3.UP * 1.5, Vector3.UP)