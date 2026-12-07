extends ColorRect
class_name Portal

@export_file("*.tscn") var next_level: String
@export var player: Node2D
@export var portal_color: Color
var elapsed_time = 0.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if not player:
		player = get_node("/root/Node2D/Player")
	var PortalArea = load("res://portal.gd")
	var portal_area: Area2D = PortalArea.new()
	var circle_shape = CircleShape2D.new()
	var collision_shape = CollisionShape2D.new()
	var radius = size.x/2
	circle_shape.radius = radius/2
	collision_shape.shape = circle_shape
	collision_shape.position = size/2
	portal_area.add_child(collision_shape)
	portal_area.next_level = next_level
	add_child(portal_area)
	
	
	self.material = ShaderMaterial.new()
	self.material.shader = load("res://portal.gdshader")
	self.material.set_shader_parameter("color", portal_color)
	self.material.set_shader_parameter("radius", radius)
	
	
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var camera: Camera2D = player.get_node(player.get_meta("camera"))
	var rect = camera.get_viewport_rect()
	material.set_shader_parameter("center", global_position + size/2 + rect.size /2 - camera.position)
	
	elapsed_time += delta;
	material.set_shader_parameter("time", elapsed_time)
