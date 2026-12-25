extends Node

var race_number: int = 1
var total_races: int = 8
var championship_points: int = 0

var points_table = [
    100, 80, 65, 50, 40,
    30, 20, 10, 5, 0
]

func add_race_result(position: int):
    if position < 1 or position > points_table.size():
        return

    championship_points += points_table[position - 1]
    race_number += 1

func get_points():
    return championship_points

func get_progress():
    return {
        "race": race_number,
        "total_races": total_races,
        "points": championship_points
    }

func reset_championship():
    race_number = 1
    championship_points = 0