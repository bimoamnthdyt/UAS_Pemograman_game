extends Node

# Memuat resource mobil ke dalam variabel tipe PackedScene
var ambulance: PackedScene = load("res://car2.tscn")  # Resource untuk mobil ambulance
var racecar: PackedScene = load("res://car.tscn")     # Resource untuk mobil balap
var monster: PackedScene = load("res://carMonster.tscn")  # Resource untuk mobil monster truck

# Memuat resource dunia/level ke dalam variabel tipe PackedScene
var wee = load("res://world_level3.tscn")  # Level dengan jalur khusus (wee)
var road = load("res://world_level6.tscn")  # Level dengan jalur datar (road)
var hill = load("res://world_level4.tscn")  # Level dengan jalur bukit (hill)
var loop = load("res://world_level5.tscn")  # Level dengan jalur lingkaran (loop)

# Variabel default untuk scene dunia dan mobil yang akan digunakan
var world_scene: PackedScene = hill  # Secara default, level bukit (hill) digunakan
var car_scene: PackedScene = monster  # Secara default, mobil monster truck digunakan

# Posisi awal mobil dalam ruang 3D
var car_position: Vector3 = Vector3(123, 6, 51)  # Posisi awal mobil (x: 123, y: 6, z: 51)
