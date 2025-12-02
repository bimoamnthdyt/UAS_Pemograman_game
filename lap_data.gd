extends HBoxContainer
class_name LapData

# Fungsi untuk menghitung menit dari waktu dalam format float
func minute(time: float) -> String:
	var m = int(floor(time)) / 60  # Mengambil menit dengan membagi waktu dalam detik dengan 60
	return str(m)  # Mengembalikan nilai menit sebagai string

# Fungsi untuk menghitung detik dari waktu dalam format float
func sec(time: float) -> String:
	var s = int(floor(time)) % 60  # Mengambil sisa detik setelah pembagian dengan 60
	if s < 10:  # Jika detik kurang dari 10, tambahkan "0" di depannya
		return "0" + str(s)
	return str(s)

# Fungsi untuk menghitung pecahan detik (desimal) dari waktu
func decimal(time: float) -> String:
	var s = int(floor((time - floor(time)) * 100))  # Mengambil 2 digit pecahan desimal
	var res = ""
	if s < 10:  # Jika nilai desimal kurang dari 10, tambahkan "0" di depannya
		res = "0" + str(s)
	else:
		res = str(s)
	return res

# Fungsi untuk mengatur teks lap saat ini
func set_lap(lap: int) -> void:
	$Lap.text = "LAP " + str(lap)  # Menampilkan informasi lap dengan format "LAP X"

# Fungsi untuk mengatur waktu pada teks
func set_time(time: float) -> void:
	time = time / 1000.0  # Mengonversi waktu dari milidetik ke detik
	$TimeMin.text = minute(time) + ":"  # Menampilkan menit diikuti dengan ":"
	$TimeSec.text = sec(time) + "."  # Menampilkan detik diikuti dengan "."
	$TimeDec.text = decimal(time)  # Menampilkan pecahan detik
