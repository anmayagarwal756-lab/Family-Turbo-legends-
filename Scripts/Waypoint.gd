extends Node3D

@export var waypoint_number: int = 0

func _ready():
    add_to_group("race_waypoints")