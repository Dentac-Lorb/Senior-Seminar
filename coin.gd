extends ColorRect
class_name Coin

@export_enum("Copper", "Silver", "Gold", "Magic")
var type: int

var values = [1, 2, 5, 10]
var colors = [Color("#B87333"), Color("666688ff"), Color("c79716ff"), Color("512ae7ff")]
var coin_color: Color:
	get:
		return colors[type]
var value: int:
	get:
		return values[type]

@export var player: Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if not player:
		player = get_node("/root/Node2D/Player")
	#if not player:
	#	player = get_node("Node2D").player
	
	# Coin area
	var collectable = Collectible.new()
	# Collider Shape
	var collider = CollisionShape2D.new()
	# Circle
	var shape = CircleShape2D.new()
	shape.radius = size.x / 2
	collider.shape = shape
	collectable.position = size / 2
	collectable.add_child(collider, true)
	collectable.value = value
	collectable.body_entered.connect(_on_body_entered)
	add_child(collectable)
	
	self.material = ShaderMaterial.new()
	self.material.shader = load("res://coin.gdshader")
	material.set_shader_parameter("color", coin_color)
	material.set_shader_parameter("radius", shape.radius)
	
	light_mask = 0
	

func _on_body_entered(body: Node2D) -> void:
	queue_free()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var camera: Camera2D = player.get_node(player.get_meta("camera"))
	var rect = camera.get_viewport_rect()
	material.set_shader_parameter("center", global_position + size/2 + rect.size /2 - camera.position)
