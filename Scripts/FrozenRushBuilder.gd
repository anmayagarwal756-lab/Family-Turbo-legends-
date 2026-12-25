extends Node3D

func _ready():
    create_snow_ground()
    create_ice_track()
    create_mountains()
    create_snow_trees()
    create_sun()

func create_snow_ground():
    var ground = MeshInstance3D.new()
    var mesh = PlaneMesh.new()
    mesh.size = Vector2(180, 180)
    ground.mesh = mesh
    ground.position.y = -0.2

    var material = StandardMaterial3D.new()
    material.albedo_color = Color(0.85, 0.93, 1.0)
    ground.material_override = material
    add_child(ground)

func create_ice_track():
    var road = MeshInstance3D.new()
    var mesh = CylinderMesh.new()
    mesh.top_radius = 38
    mesh.bottom_radius = 38
    mesh.height = 0.3
    road.mesh = mesh
    road.position.y = 0.1

    var material = StandardMaterial3D.new()
    material.albedo_color = Color(0.35, 0.75, 0.95)
    road.material_override = material
    add_child(road)

func create_mountains():
    for i in range(10):
        var mountain = MeshInstance3D.new()
        var mesh = CylinderMesh.new()
        mesh.top_radius = 0
        mesh.bottom_radius = 15
        mesh.height = randf_range(18, 35)
        mountain.mesh = mesh
        mountain.position = Vector3(
            randf_range(-80, 80),
            mesh.height / 2,
            randf_range(-80, 80)
        )

        var material = StandardMaterial3D.new()
        material.albedo_color = Color(0.65, 0.8, 0.95)
        mountain.material_override = material
        add_child(mountain)

func create_snow_trees():
    for i in range(25):
        var tree = MeshInstance3D.new()
        var mesh = PrismMesh.new()
        mesh.size = Vector3(4, 8, 4)
        tree.mesh = mesh
        tree.position = Vector3(
            randf_range(-75, 75),
            4,
            randf_range(-75, 75)
        )

        var material = StandardMaterial3D.new()
        material.albedo_color = Color(0.9, 0.97, 1.0)
        tree.material_override = material
        add_child(tree)

func create_sun():
    var sun = DirectionalLight3D.new()
    sun.rotation_degrees = Vector3(-45, -30, 0)
    sun.light_energy = 1.2
    add_child(sun)