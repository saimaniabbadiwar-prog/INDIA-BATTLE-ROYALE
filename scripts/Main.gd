extends Node3D

func _ready():
    create_arena()

func create_arena():
    var floor = MeshInstance3D.new()
    var mesh = PlaneMesh.new()
    mesh.size = Vector2(80, 80)
    floor.mesh = mesh

    var material = StandardMaterial3D.new()
    material.albedo_color = Color(0.2, 0.35, 0.2)
    floor.material_override = material
    add_child(floor)

    var label = Label3D.new()
    label.text = "INDIA BATTLE ROYALE"
    label.position = Vector3(0, 2, -5)
    add_child(label)
