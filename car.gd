extends VehicleBody3D

# Konstanta untuk menentukan batas maksimum kemudi dan kekuatan mesin kendaraan
const MAX_STEER = 0.8  # Maksimum sudut kemudi
const ENGINE_POWER = 400  # Kekuatan mesin kendaraan

# Fungsi _ready dipanggil ketika node dimasukkan ke dalam scene tree
func _ready() -> void:
	# Mengatur mode mouse ke mode tangkapan kursor
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

# Fungsi _process dipanggil setiap frame untuk logika yang tidak terkait fisika
func _process(delta: float) -> void:
	# Mengubah nilai kemudi secara bertahap berdasarkan input pengguna (tekanan tombol kanan/kiri)
	steering = move_toward(steering, Input.get_axis("ui_right", "ui_left") * MAX_STEER, delta * 2.5)
	
	# Mengatur gaya mesin berdasarkan input pengguna (tekanan tombol atas/bawah)
	engine_force = Input.get_axis("ui_down", "ui_up") * ENGINE_POWER
