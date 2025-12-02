extends Node3D

# Variabel yang diekspor untuk menghubungkan node kendaraan (VehicleBody3D)
@export var car: VehicleBody3D

# Fungsi yang dipanggil ketika node diinisialisasi
func _ready() -> void:
	car.global_position = Vector3(16.5, 0.5, -22.8)  # Menetapkan posisi awal kendaraan di dunia 3D

# Fungsi yang dipanggil setiap frame untuk logika non-fisik
func _process(delta: float) -> void:
	pass  # Tidak ada logika yang diproses saat ini
