extends Node

var maps = [
    {
        "name": "Paradise Coast",
        "theme": "Tropical Beach",
        "laps": 2
    },
    {
        "name": "Frozen Rush",
        "theme": "Snowy Mountains",
        "laps": 2
    },
    {
        "name": "Desert Dash",
        "theme": "Desert",
        "laps": 2
    },
    {
        "name": "Jungle Mayhem",
        "theme": "Jungle",
        "laps": 2
    },
    {
        "name": "Volcano Valley",
        "theme": "Volcano",
        "laps": 2
    },
    {
        "name": "Neon City",
        "theme": "Futuristic City",
        "laps": 2
    },
    {
        "name": "Toyland Speedway",
        "theme": "Amusement Park",
        "laps": 2
    },
    {
        "name": "Ocean Kingdom",
        "theme": "Underwater Fantasy",
        "laps": 2
    }
]

var selected_map: int = 0

func select_map(index: int):
    if index >= 0 and index < maps.size():
        selected_map = index

func get_selected_map():
    return maps[selected_map]

func get_all_maps():
	    return maps