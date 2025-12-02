# Script untuk mengontrol perilaku kendaraan pemain
extends VehicleBody3D

# Variabel yang diekspor untuk menentukan batas kemudi maksimum dan kekuatan mesin
@export var MAX_STEER = 0.40
@export var ENGINE_POWER = 400

# Mendapatkan referensi node CameraPivot dan Camera3D menggunakan @onready
@onready var camera_pivot: Node3D = $CameraPivot
@onready var camera_3d: Camera3D = $CameraPivot/Camera3D

# Variabel untuk menyimpan posisi yang akan dilihat oleh kamera
var lookat

# Fungsi _ready dipanggil ketika node dimasukkan ke dalam scene tree
func _ready() -> void:
	# Mengatur posisi pusat massa kendaraan
	center_of_mass = %CenterOfMass.position
	
	# Mengatur posisi awal untuk kamera melihat kendaraan
	lookat = global_position
	
	# (Opsional) Mengatur mode mouse ke mode tangkapan kursor (komentar dihapus jika dibutuhkan)
	# Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

# Fungsi _process dipanggil setiap frame untuk logika yang tidak terkait fisika
func _process(_delta: float) -> void:
	# Jika kendaraan jatuh di bawah y = -20 (misalnya jatuh dari peta), muat ulang scene
	if global_position.y < -20:
		get_tree().reload_current_scene()

# Fungsi _physics_process dipanggil setiap frame untuk logika terkait fisika
func _physics_process(delta: float) -> void:
	# Menyesuaikan sudut kemudi secara bertahap berdasarkan input pengguna
	steering = move_toward(steering, Input.get_axis("ui_right", "ui_left") * MAX_STEER, delta * 2.5)
	
	# Mengatur gaya mesin berdasarkan input pengguna
	engine_force = Input.get_axis("ui_down", "ui_up") * ENGINE_POWER

	# Mengatur posisi kamera pivot mendekati posisi kendaraan
	camera_pivot.global_position = camera_3d.global_position.lerp(global_position, delta * 20.0)
	
	# Mengatur transformasi kamera pivot mendekati transformasi kendaraan
	camera_pivot.transform = camera_pivot.transform.interpolate_with(transform, delta * 5.0)
	
	# Memperbarui posisi target yang akan dilihat kamera (dengan mempertimbangkan kecepatan kendaraan)
	lookat = lookat.lerp(global_position + linear_velocity, delta * 5.0)
	
	# Mengatur kamera untuk melihat ke posisi target
	camera_3d.look_at(lookat)
