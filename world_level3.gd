extends Node3D

const random_seed = 123
var rng = RandomNumberGenerator.new()

signal checkpoint_reached(checkpoint_idx: int, number_of_checkpoints: int)

func get_all_children(in_node, array := []):
	array.push_back(in_node)
	for child in in_node.get_children():
		array = get_all_children(child, array)
	return array  

func isTree(e: Node3D) -> bool:
	return e.name.begins_with("tree")

func random_modify(n: Node3D) -> void:
	n.rotate_y(rng.randf())
	n.scale *= rng.randf_range(1.0, 1.2)
	if rng.randi_range(0, 10) == 1:
		n.scale *= rng.randf_range(1.0, 1.5)	
	n.global_position.x += rng.randf_range(0, 0.01)
	n.global_position.z += rng.randf_range(0, 0.01)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	rng.seed = random_seed
	for element in get_all_children(get_tree().get_root()):
		if (element is Node3D) and isTree(element):
			pass
			#random_modify(element)
	
	var checkpoints = %CheckPoints.get_children()
	for chk_point_node in checkpoints:
		connect_signal_to(chk_point_node, checkpoints.size())
		

func connect_signal_to(checkpoint_area: Area3D, number_of_checkpoints: int):
	var chkp_idx = int(checkpoint_area.name.replace("CheckPoint", ""))
	checkpoint_area.body_entered.connect(
		Callable(_body_entered).bind(chkp_idx, number_of_checkpoints)
	)
	

func _body_entered(body: Node3D, areaIdx: int, number_of_checkpoints: int) -> void:
	if body is VehicleBody3D:
		checkpoint_reached.emit(areaIdx, number_of_checkpoints)
