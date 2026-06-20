extends Camera3D

@export var target: NodePath = NodePath("../Puppet")  # Make sure this points to your puppet
@export var distance: float = 14.0
@export var height: float = 9.0
@export var smoothness: float = 6.0

var target_node: Node3D

func _ready():
	target_node = get_node_or_null(target)
	if target_node:
		print("✅ Camera following puppet!")
	else:
		print("❌ Camera can't find puppet! Check Target field.")

func _process(delta):
	if not target_node:
		return
	
	# Follow from behind and above
	var desired_pos = target_node.global_position + Vector3(0, height, distance)
	global_position = global_position.lerp(desired_pos, smoothness * delta)
	
	# Look at puppet
	look_at(target_node.global_position + Vector3(0, 2, 0))
