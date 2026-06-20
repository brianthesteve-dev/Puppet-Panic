extends Node3D

@onready var torso = $Torso
@onready var head = $Head
@onready var left_arm = $LeftArm
@onready var right_arm = $RightArm
@onready var left_leg = $LeftLeg
@onready var right_leg = $RightLeg

var f_charge = 0.0
var h_charge = 0.0

func _ready():
	print("✅ Gravity + Weight tuned version")

func _physics_process(delta):
	var limb_force = 450 * delta      # Lower = less flying
	var body_force = 650 * delta
	
	# Limb only pulls (A S K L)
	if Input.is_key_pressed(KEY_A): left_leg.apply_central_impulse(Vector3(0, 1.8, 0) * limb_force)
	if Input.is_key_pressed(KEY_S): left_arm.apply_central_impulse(Vector3(0, 1.6, 0) * limb_force)
	if Input.is_key_pressed(KEY_K): right_arm.apply_central_impulse(Vector3(0, 1.6, 0) * limb_force)
	if Input.is_key_pressed(KEY_L): right_leg.apply_central_impulse(Vector3(0, 1.8, 0) * limb_force)
	
	# Whole body movement
	if Input.is_key_pressed(KEY_D): torso.apply_central_impulse(Vector3(0, 0, -1) * body_force * 2)
	if Input.is_key_pressed(KEY_J): torso.apply_central_impulse(Vector3(0, 0, 1) * body_force * 2)
	
	# F - Wind-up Up
	if Input.is_key_pressed(KEY_F):
		f_charge += delta * 5
		torso.apply_central_impulse(Vector3(0, 2.2, 0) * body_force * (1 + f_charge))
	else:
		f_charge = 0.0
	
	# H - Wind-up Down
	if Input.is_key_pressed(KEY_H):
		h_charge += delta * 4.5
		torso.apply_central_impulse(Vector3(0, -2.8, 0) * body_force * (1 + h_charge))
	else:
		h_charge = 0.0
