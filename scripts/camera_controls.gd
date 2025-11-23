extends Camera3D

@export var target: Node3D
@export var distance := 20.0             # how far back the camera sits
@export var height := 15.0               # how high the camera sits
@export var angle_deg := -30.0           # tilt angle downward
@export var follow_speed := 5.0          # smoothing
@export var room_center_offset := Vector3.ZERO  # offset if needed

func _ready() -> void:
	# Ensure the camera is in orthographic mode
	projection = PROJECTION_ORTHOGONAL
	size = 12.0

func _process(delta: float) -> void:
	if target == null:
		return

	# Compute the ideal camera position
	var center_pos: Vector3 = target.global_transform.origin + room_center_offset

	# Convert angle to radians
	#var rad := deg_to_rad(angle_deg)

	# Camera offset based on angle & distance
	var offset := Vector3(
		0,
		height,
		distance
	)

	# Position camera
	var desired_pos := center_pos + offset

	# Smooth movement
	global_transform.origin = global_transform.origin.lerp(desired_pos, follow_speed * delta)

	# Make camera look at room center
	look_at(center_pos, Vector3.UP)
