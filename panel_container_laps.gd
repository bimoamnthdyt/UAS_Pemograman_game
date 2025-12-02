extends PanelContainer
class_name LapsContainer

# Preload scene LapData untuk digunakan sebagai template
var lap_data_scene = preload("res://lap_data.tscn")

# Variabel untuk menyimpan data lap saat ini
var current_lap: LapData
# Variabel untuk menghitung jumlah lap
var lap_counter = 0

# Fungsi untuk memperbarui waktu pada lap saat ini
func current_lap_msec(ms: float):
	if current_lap:  # Memastikan ada lap yang aktif
		current_lap.set_time(ms)  # Memperbarui waktu lap saat ini

# Fungsi untuk memulai lap baru
func new_lap():
	lap_counter += 1  # Menambahkan 1 ke jumlah lap
	var newlap: LapData = lap_data_scene.instantiate()  # Membuat instance LapData baru
	newlap.set_lap(lap_counter)  # Mengatur nomor lap baru
	newlap.set_time(0)  # Mengatur waktu awal lap menjadi 0
	$VBoxContainer.add_child(newlap)  # Menambahkan instance LapData baru ke VBoxContainer sebagai anak
	current_lap = newlap  # Menjadikan lap baru sebagai lap aktif
