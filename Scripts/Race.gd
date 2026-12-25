extends Node3D

# FAMILY TURBO LEGENDS
# First playable racing prototype

var kart: CharacterBody3D
var camera: Camera3D
var speed := 0.0
var max_speed := 38.0
var acceleration := 24.0
var braking := 35.0
var steering := 2.5

var controls = {
	"left": false,
	"right": false,
	"accelerate": false,
	"brake": false,
	"drift": false
}

var speed_label: Label


func _ready():
	create_environment()
	create_track()
	create_kart()
	create_camera()
	create_mobile_controls()


# ---------------- ENVIRONMENT ----------------

func create_environment():
	var sun = DirectionalLight3D.new()
	sun.rotation_degrees = Vector3(-55, -30, 0)
	sun.light_energy = 1.5
	add_child(sun)

	var ground = MeshInstance3D.new()
	var plane = PlaneMesh.new()
	plane.size = Vector2(200, 200)
	ground.mesh = plane

	var grass = StandardMaterial3D.new()
	grass.albedo_color = Color(0.15, 0.55, 0.20)
	ground.material_override = grass
	add_child(ground)

	var world = WorldEnvironment.new()
	var environment = Environment.new()
	environment.background_mode = Environment.BG_SKY
	environment.sky = Sky.new()
	environment.sky.sky_material = ProceduralSkyMaterial.new()
	world.environment = environment
	add_child(world)


# ---------------- RACING TRACK ----------------

func create_track():
	var road = MeshInstance3D.new()
	var mesh = ArrayMesh.new()

	var vertices = PackedVector3Array()
	var normals = PackedVector3Array()
	var indices = PackedInt32Array()

	var segments = 120
	var inner_radius = 25.0
	var outer_radius = 38.0

	for i in range(segments + 1):
		var angle = TAU * float(i) / segments

		var inner = Vector3(
			cos(angle) * inner_radius,
			0.08,
			sin(angle) * inner_radius
		)

		var outer = Vector3(
			cos(angle) * outer_radius,
			0.08,
			sin(angle) * outer_radius
		)

		vertices.append(inner)
		vertices.append(outer)

		normals.append(Vector3.UP)
		normals.append(Vector3.UP)

	for i in range(segments):
		var a = i * 2
		var b = a + 1
		var c = a + 2
		var d = a + 3

		indices.append_array([a, c, b, b, c, d])

	var arrays = []
	arrays.resize(Mesh.ARRAY_MAX)
	arrays[Mesh.ARRAY_VERTEX] = vertices
	arrays[Mesh.ARRAY_NORMAL] = normals
	arrays[Mesh.ARRAY_INDEX] = indices

	mesh.add_surface_from_arrays(
		Mesh.PRIMITIVE_TRIANGLES,
		arrays
	)

	road.mesh = mesh

	var road_material = StandardMaterial3D.new()
	road_material.albedo_color = Color(0.12, 0.12, 0.14)
	road.material_override = road_material

	add_child(road)
	road.create_trimesh_collision()


# ---------------- KART ----------------

func create_kart():
	kart = CharacterBody3D.new()
	kart.name = "PlayerKart"
	kart.position = Vector3(0, 0.8, 31.5)
	kart.rotation.y = PI / 2
	kart.add_to_group("player")
	add_child(kart)

	var collision = CollisionShape3D.new()
	var box = BoxShape3D.new()
	box.size = Vector3(1.8, 0.9, 2.8)
	collision.shape = box
	kart.add_child(collision)

	# Main kart body
	var body = MeshInstance3D.new()
	var body_mesh = BoxMesh.new()
	body_mesh.size = Vector3(1.8, 0.5, 2.8)
	body.mesh = body_mesh
	body.position.y = 0.2

	var body_material = StandardMaterial3D.new()
	body_material.albedo_color = Color(0.05, 0.35, 1.0)
	body.material_override = body_material
	kart.add_child(body)

	# Driver seat
	var seat = MeshInstance3D.new()
	var seat_mesh = BoxMesh.new()
	seat_mesh.size = Vector3(1.0, 0.8, 0.9)
	seat.mesh = seat_mesh
	seat.position = Vector3(0, 0.8, 0.2)

	var seat_material = StandardMaterial3D.new()
	seat_material.albedo_color = Color(0.95, 0.15, 0.12)
	seat.material_override = seat_material
	kart.add_child(seat)

	# Four wheels
	for x in [-1.0, 1.0]:
		for z in [-0.85, 0.85]:
			var wheel = MeshInstance3D.new()
			var wheel_mesh = CylinderMesh.new()
			wheel_mesh.top_radius = 0.38
			wheel_mesh.bottom_radius = 0.38
			wheel_mesh.height = 0.28
			wheel.mesh = wheel_mesh
			wheel.position = Vector3(x, -0.15, z)
			wheel.rotation.z = PI / 2

			var wheel_material = StandardMaterial3D.new()
			wheel_material.albedo_color = Color(0.04, 0.04, 0.04)
			wheel.material_override = wheel_material

			kart.add_child(wheel)


# ---------------- CAMERA ----------------

func create_camera():
	camera = Camera3D.new()
	camera.position = Vector3(0, 5, 9)
	camera.fov = 75
	add_child(camera)
	camera.current = true


func update_camera(delta):
	var target = kart.global_position
	var behind = kart.global_transform.basis.z * 8.0

	var desired_position = target + behind + Vector3(0, 4, 0)

	camera.global_position = camera.global_position.lerp(
		desired_position,
		5.0 * delta
	)

	camera.look_at(target + Vector3(0, 1, 0))


# ---------------- DRIVING ----------------

func _physics_process(delta):
	if kart == null:
		return

	if controls["accelerate"]:
		speed += acceleration * delta
	elif controls["brake"]:
		speed -= braking * delta
	else:
		speed = move_toward(speed, 0.0, 5.0 * delta)

	speed = clamp(speed, -10.0, max_speed)

	var steer_direction = 0.0

	if controls["left"]:
		steer_direction += 1.0

	if controls["right"]:
		steer_direction -= 1.0

	var drift_multiplier = 1.6 if controls["drift"] else 1.0

	if abs(speed) > 0.5:
		kart.rotate_y(
			steer_direction * steering *
			drift_multiplier * delta
		)

	var forward = -kart.global_transform.basis.z

	kart.velocity.x = forward.x * speed
	kart.velocity.z = forward.z * speed

	if not kart.is_on_floor():
		kart.velocity.y -= 24.0 * delta
	else:
		kart.velocity.y = 0.0

	kart.move_and_slide()

	update_camera(delta)

	speed_label.text = "SPEED: " + str(int(abs(speed)))


# ---------------- MOBILE CONTROLS ----------------

func create_mobile_controls():
	var layer = CanvasLayer.new()
	add_child(layer)

	speed_label = Label.new()
	speed_label.text = "SPEED: 0"
	speed_label.position = Vector2(30, 25)
	speed_label.add_theme_font_size_override("font_size", 28)
	layer.add_child(speed_label)

	add_control_button(layer, "LEFT", "left", Vector2(30, 550))
	add_control_button(layer, "RIGHT", "right", Vector2(150, 550))
	add_control_button(layer, "BRAKE", "brake", Vector2(900, 550))
	add_control_button(layer, "DRIFT", "drift", Vector2(1030, 550))
	add_control_button(layer, "GO!", "accelerate", Vector2(1160, 550))


func add_control_button(layer, title, action, position):
	var button = Button.new()

	button.text = title
	button.position = position
	button.size = Vector2(105, 85)
	button.add_theme_font_size_override("font_size", 20)

	layer.add_child(button)

	button.button_down.connect(
		func():
			controls[action] = true
	)

	button.button_up.connect(
		func():
			controls[action] = false
	)


func _process(delta):
	if kart != null:
		update_camera(delta)