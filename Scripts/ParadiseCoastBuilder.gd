extends Node3D

@export var track_radius: float = 32.0
@export var road_width: float = 12.0
@export var segments: int = 64

func _ready():
    create_island()
    create_track()
    create_palms()
    create_sun()

func create_island():
    var island = MeshInstance3D.new()
    var mesh = CylinderMesh.new()
    mesh.top_radius = 65.0
    mesh.bottom_radius = 65.0
    mesh.height = 2.0
    island.mesh = mesh
    island.position.y = -1.5

    var material = StandardMaterial3D.new()
    material.albedo_color = Color(0.9, 0.75, 0.4)
    island.material_override = material
    add_child(island)

func create_track():
    var road = MeshInstance3D.new()
    var mesh = ArrayMesh.new()
    var vertices = PackedVector3Array()
    var indices = PackedInt32Array()

    for i in range(segments):
        var a = TAU * i / segments
        var b = TAU * (i + 1) / segments

        var inner = track_radius - road_width / 2.0
        var outer = track_radius + road_width / 2.0

        var start = vertices.size()

        vertices.append(Vector3(cos(a) * inner, 0.1, sin(a) * inner))
        vertices.append(Vector3(cos(a) * outer, 0.1, sin(a) * outer))
        vertices.append(Vector3(cos(b) * inner, 0.1, sin(b) * inner))
        vertices.append(Vector3(cos(b) * outer, 0.1, sin(b) * outer))

        indices.append_array([
            start, start + 1, start + 2,
            start + 1, start + 3, start + 2
        ])

    var arrays = []
    arrays.resize(Mesh.ARRAY_MAX)
    arrays[Mesh.ARRAY_VERTEX] = vertices
    arrays[Mesh.ARRAY_INDEX] = indices

    mesh.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arrays)
    road.mesh = mesh

    var material = StandardMaterial3D.new()
    material.albedo_color = Color(0.18, 0.2, 0.22)
    road.material_override = material

    add_child(road)

    var collision = StaticBody3D.new()
    var shape = CollisionShape3D.new()
    var collision_shape = ConcavePolygonShape3D.new()
    collision_shape.set_faces(vertices)
    shape.shape = collision_shape
    collision.add_child(shape)
    add_child(collision)

func create_palms():
    for i in range(12):
        var angle = TAU * i / 12
        var palm = MeshInstance3D.new()
        var mesh = CylinderMesh.new()
        mesh.top_radius = 0.15
        mesh.bottom_radius = 0.3
        mesh.height = 5.0
        palm.mesh = mesh
        palm.position = Vector3(cos(angle) * 52, 2.5, sin(angle) * 52)

        var material = StandardMaterial3D.new()
        material.albedo_color = Color(0.45, 0.25, 0.1)
        palm.material_override = material
        add_child(palm)

func create_sun():
    var sun = DirectionalLight3D.new()
    sun.rotation_degrees = Vector3(-45, -30, 0)
    sun.light_energy = 1.5
    add_child(sun)