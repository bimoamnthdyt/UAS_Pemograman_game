extends CanvasLayer

# Kurva kecepatan untuk normalisasi kecepatan
@export var speed_curve: Curve

# Variabel untuk menyimpan waktu awal dan kecepatan maksimum
var start: int
var max_speed: int = 0

# Referensi ke LapsContainer untuk mengelola lap
var lap_container: LapsContainer

# Fungsi yang dijalankan saat node siap
func _ready() -> void:
	# Menghubungkan LapsContainer dari PanelContainer di UI
	lap_container = %PanelContainerLaps

# Fungsi yang dipanggil setiap frame
func _process(_delta: float) -> void:
	# Hitung waktu sejak lap dimulai
	var t = Time.get_ticks_msec() - start
	# Perbarui waktu lap saat ini
	lap_container.current_lap_msec(t)

# Fungsi untuk menangani lap yang selesai
func lap_finished():
	# Simpan waktu saat lap selesai
	start = Time.get_ticks_msec()
	# Buat lap baru di lap_container
	lap_container.new_lap()

# Array untuk menyimpan riwayat kecepatan
var speed_history: Array[float] = []

# Fungsi untuk menghitung kecepatan dengan riwayat
func calculate_speed_with_history(current_speed: float) -> float:
	# Tambahkan kecepatan saat ini ke riwayat
	speed_history.push_back(current_speed)
	# Batasi riwayat ke ukuran maksimum 10
	while speed_history.size() > 10:
		speed_history.pop_front()
	# Duplikasi dan urutkan riwayat untuk mendapatkan nilai tengah
	var sorted = speed_history.duplicate()
	sorted.sort()
	return sorted[sorted.size() / 2]

# Fungsi untuk mengatur kecepatan dan memperbarui UI
func set_speed(speed: float):
	# Hitung kecepatan menggunakan riwayat untuk stabilitas
	speed = calculate_speed_with_history(speed)
	var current_speed: int = int(round(speed))
	# Perbarui kecepatan maksimum jika kecepatan saat ini lebih besar
	max_speed = max(current_speed, max_speed)

	# Normalisasi kecepatan berdasarkan speed_curve
	var normalised_speed_percentage = round(remap(speed_curve.sample(remap(current_speed, 0, 1000, 0, 1)), 0, 1, 0, 100))
	# Perbarui teks kecepatan di label
	%LabelSpeedKmph.text = str(current_speed) + " KPH"
	# Perbarui slider untuk menunjukkan persentase kecepatan
	%HSliderSpeedWatch.value = normalised_speed_percentage
