extends Control

# Fungsi yang dipanggil saat node diinisialisasi
func _ready() -> void:
	_on_button_race_car_pressed()  # Memilih mobil balap sebagai default
	_on_loop_pressed()  # Memilih level loop sebagai default

# Fungsi untuk memilih ambulance sebagai kendaraan
func _on_button_ambulance_pressed() -> void:
	Config.car_scene = Config.ambulance  # Menyetel scene kendaraan ke ambulance
	%SelectedVehicle.text = %ButtonAmbulance.text  # Menampilkan nama kendaraan yang dipilih di UI

# Fungsi untuk memilih monster truck sebagai kendaraan
func _on_button_monster_pressed() -> void:
	Config.car_scene = Config.monster  # Menyetel scene kendaraan ke monster truck
	%SelectedVehicle.text = %ButtonMonster.text  # Menampilkan nama kendaraan yang dipilih di UI

# Fungsi untuk memilih mobil balap sebagai kendaraan
func _on_button_race_car_pressed() -> void:
	Config.car_scene = Config.racecar  # Menyetel scene kendaraan ke mobil balap
	%SelectedVehicle.text = %ButtonRaceCar.text  # Menampilkan nama kendaraan yang dipilih di UI

# Fungsi untuk memilih level jalan datar (flat)
func _on_flat_pressed() -> void:
	Config.world_scene = Config.road  # Menyetel scene dunia ke jalan datar
	%SelectedPit.text = %Flat.text  # Menampilkan nama level yang dipilih di UI

# Fungsi untuk memilih level loop
func _on_loop_pressed() -> void:
	Config.world_scene = Config.loop  # Menyetel scene dunia ke level loop
	%SelectedPit.text = %Loop.text  # Menampilkan nama level yang dipilih di UI

# Fungsi untuk memilih level loop kedua
func _on_loop_2_pressed() -> void:
	Config.world_scene = Config.wee  # Menyetel scene dunia ke level loop kedua
	%SelectedPit.text = %Wee.text  # Menampilkan nama level yang dipilih di UI

# Fungsi untuk memilih level bukit (hills)
func _on_hills_pressed() -> void:
	Config.world_scene = Config.hill  # Menyetel scene dunia ke level bukit
	%SelectedPit.text = %Hills.text  # Menampilkan nama level yang dipilih di UI

# Fungsi untuk memulai permainan
func _on_button_start_pressed() -> void:
	get_tree().change_scene_to_file("res://base_game.tscn")  # Beralih ke scene utama game
