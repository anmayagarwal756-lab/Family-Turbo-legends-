extends Control

func _ready():
    $Play.pressed.connect(_on_play_pressed)
    $Multiplayer.pressed.connect(_on_multiplayer_pressed)
    $Garage.pressed.connect(_on_garage_pressed)

func _on_play_pressed():
    get_tree().change_scene_to_file("res://Scenes/Race.tscn")

func _on_multiplayer_pressed():
    print("Multiplayer selected")

func _on_garage_pressed():
    print("Garage selected")