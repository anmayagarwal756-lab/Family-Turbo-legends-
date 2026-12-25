extends CharacterBody3D

@export var speed: float = 18.0
@export var turn_speed: float = 3.0
@export var waypoint_distance: float = 4.0

var waypoints: Array[Node3D] = []
var current_waypoint: int = 0

func _ready():
    for point in get_tree().get_nodes_in_group("race_waypoints"):
        waypoints.append(point)

func _physics_process(delta):
    if waypoints.is_empty():
        return

    var target = waypoints[current_waypoint]
    var direction = target.global_position - global_position
    direction.y = 0

    if direction.length() < waypoint_distance:
        current_waypoint = (current_waypoint + 1) % waypoints.size()
        return

    direction = direction.normalized()
    var target_angle = atan2(-direction.x, -direction.z)

    rotation.y = lerp_angle(rotation.y, target_angle, turn_speed * delta)

    var forward = -global_transform.basis.z
    velocity.x = forward.x * speed
    velocity.z = forward.z * speed

    if not is_on_floor():
        velocity.y -= 24.0 * delta

    move_and_slide()