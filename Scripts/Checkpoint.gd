extends Area3D

signal checkpoint_reached

var activated := false

func _ready():
    body_entered.connect(_on_body_entered)

func _on_body_entered(body):
    if activated:
        return

    if body.is_in_group("player_kart"):
        activated = true
        checkpoint_reached.emit()

func reset_checkpoint():
    activated = false