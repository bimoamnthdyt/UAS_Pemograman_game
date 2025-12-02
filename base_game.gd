extends Node3D

# Variabel yang diekspor untuk menentukan dunia, mobil, dan posisi mobil
@export var world_scene: PackedScene
@export var car_scene: PackedScene
@export var car_position: Vector3

# Variabel untuk menyimpan referensi dunia, mobil, titik awal, dan posisi terakhir mobil
var world: Node3D
var car: VehicleBody3D
var start: CollisionObject3D
var car_last_position: Vector3

# Menyimpan status apakah lap pertama dimulai, dan checkpoint terakhir yang dilewati
var first_lap_start: bool = true
var last_checkpoint: int = 0

# Fungsi _ready dipanggil ketika node dimasukkan ke dalam scene tree
func _ready() -> void:
	# Mengambil pengaturan dunia, mobil, dan posisi mobil dari Config
	world_scene = Config.world_scene
	car_scene = Config.car_scene
	car_position = Config.car_position
	
	# Membuat instance dunia dan mobil dari scene yang telah diatur
	world = world_scene.instantiate()
	car = car_scene.instantiate()
	
	# Menambahkan dunia dan mobil ke dalam node
	add_child(world)
	add_child(car)
	
	# Mengatur posisi dan rotasi awal mobil
	car.global_position = car_position
	car.rotation_degrees = Vector3(0, 90, 0)
	
	# Menyimpan posisi awal mobil sebagai posisi terakhir
	car_last_position = car_position
	
	# Menghubungkan sinyal checkpoint_reached ke fungsi checkpoint_reached
	world.checkpoint_reached.connect(checkpoint_reached)

# Fungsi untuk memeriksa apakah checkpoint berikutnya valid
func is_valid_next_checkpoint(checkpoint_idx: int, number_of_checkpoints: int) -> bool:
	# Check apakah checkpoint berikutnya adalah checkpoint yang benar atau jika lap dimulai ulang
	return last_checkpoint + 1 == checkpoint_idx or (last_checkpoint + 1 == number_of_checkpoints and checkpoint_idx == 0)

# Fungsi untuk menangani input pengguna
func _input(event: InputEvent) -> void:
	# Jika tombol "reload" ditekan, kembali ke scene kontrol
	if event.is_action_pressed("reload"):
		get_tree().change_scene_to_file("res://control.tscn")

# Fungsi yang dipanggil ketika checkpoint dicapai
func checkpoint_reached(checkpoint_idx: int, number_of_checkpoints: int):
	# Menampilkan log checkpoint yang dicapai
	print("checkpoint_reached: ", str(checkpoint_idx), "/", str(number_of_checkpoints))
	
	# Jika ini adalah lap pertama, setel flag dan mulai lap baru
	if first_lap_start:
		first_lap_start = false
		%UI.lap_finished() # Memanggil fungsi lap selesai pada UI
		return

	# Memeriksa apakah checkpoint berikutnya valid
	if is_valid_next_checkpoint(checkpoint_idx, number_of_checkpoints):
		print("checkpoint: ", str(checkpoint_idx), "/", str(number_of_checkpoints))
		last_checkpoint = checkpoint_idx
		
		# Jika checkpoint terakhir adalah 0, artinya lap selesai
		if last_checkpoint == 0:
			%UI.lap_finished()

# Fungsi yang dijalankan setiap frame
func _process(delta: float) -> void:
	# Mengambil posisi mobil saat ini
	var car_current_position: Vector3 = car.global_position
	
	# Menghitung jarak yang ditempuh mobil sejak frame sebelumnya
	var distance_meter = car_current_position.distance_squared_to(car_last_position)
	
	# Menghitung kecepatan mobil dalam km/jam (3.6 digunakan untuk konversi)
	var speed: float = 3.6 * distance_meter / delta
	
	# Mengatur kecepatan pada UI
	%UI.set_speed(speed)

	# Menyimpan posisi mobil saat ini sebagai posisi terakhir
	car_last_position = car_current_position
