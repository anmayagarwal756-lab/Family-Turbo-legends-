extends Node

signal lap_changed(current_lap: int)
signal race_finished

@export var total_laps: int = 2

var current_lap: int = 1
var race_started: bool = false
var race_completed: bool = false
var checkpoints_passed: int = 0
var total_checkpoints: int = 3

func start_race():
    current_lap = 1
    checkpoints_passed = 0
    race_started = true
    race_completed = false

func checkpoint_completed():
    if not race_started or race_completed:
        return

    checkpoints_passed += 1

    if checkpoints_passed >= total_checkpoints:
        finish_lap()

func finish_lap():
    checkpoints_passed = 0

    if current_lap < total_laps:
        current_lap += 1
        lap_changed.emit(current_lap)
    else:
        race_completed = true
        race_started = false
        race_finished.emit()

func get_race_status():
    return {
        "lap": current_lap,
        "total_laps": total_laps,
        "finished": race_completed
    }