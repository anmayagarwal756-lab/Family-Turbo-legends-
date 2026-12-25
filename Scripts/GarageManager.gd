extends Node

var karts = [
    {"name": "Turbo Bolt", "speed": 8, "handling": 7},
    {"name": "Thunder X", "speed": 9, "handling": 6},
    {"name": "Beach Rider", "speed": 7, "handling": 9},
    {"name": "Frost Runner", "speed": 8, "handling": 8},
    {"name": "Desert Fang", "speed": 9, "handling": 7},
    {"name": "Jungle Beast", "speed": 7, "handling": 8},
    {"name": "Volcano GT", "speed": 10, "handling": 6},
    {"name": "Neon Phantom", "speed": 9, "handling": 9},
    {"name": "Toy Rocket", "speed": 8, "handling": 10},
    {"name": "Ocean Storm", "speed": 10, "handling": 8}
]

var selected_kart: int = 0
var unlocked_karts: Array[int] = [0]

func select_kart(index: int):
    if index in unlocked_karts:
        selected_kart = index

func unlock_kart(index: int):
    if index >= 0 and index < karts.size():
        if not index in unlocked_karts:
            unlocked_karts.append(index)

func get_selected_kart():
    return karts[selected_kart]

func get_all_karts():
    return karts