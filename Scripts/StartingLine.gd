extends Area3D

signal race_started

var triggered := false

func _ready():
    body_entered.connect(_on_body_entered)

func _on_body_entered(body):
    if triggered:
        return

    if body.is_in_group("player_kart"):
        triggered = true
        race_started.emit()

func reset():
    triggered = false