extends CharacterBody2D

@export var speed = 400
@export var constraint_magnitude = 100
@export var middle: RigidBody2D
@export var tail: RigidBody2D
@export var tail2: RigidBody2D
@export var camera: Camera2D
var wave_timer = 0.0
var go_to_pos: Vector2 = Vector2.ZERO
var look: float = 0.0
var mouse_down: bool = false
@onready var camera_target_pos = camera.position
@onready var camera_from_pos = camera.position

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	go_to_pos = global_position



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	#material.set_shader_parameter("pos1", position)
	#material.set_shader_parameter("pos2", get_parent().get_child(1).position)
	#material.set_shader_parameter("pos2", get_parent().get_child(2).position)
	if camera.position == camera_target_pos:
		return
	var camera_move = (camera_target_pos - camera_from_pos) * delta
	if (camera_target_pos - camera.position).length() < camera_move.length():
		camera.position = camera_target_pos
		return
	camera.position += camera_move
	
	
func _input(event: InputEvent) -> void:
	if event.is_action_pressed(&"click"):
		mouse_down = true
	if event.is_action_released(&"click"):
		mouse_down = false
	if event.is_action_released("recenter_camera"):
		camera_target_pos = position
		camera_from_pos = camera.position
		#camera.offset = position
		
		

	
func get_input(_delta):
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		var target = get_global_mouse_position()

		if global_position.distance_to(target) > 10:
			var direction = global_position.direction_to(target)
			velocity = direction * speed
			rotation = direction.angle()
		else:
			velocity = Vector2.ZERO
	else:
		velocity = Vector2.ZERO
	
	
	
func _physics_process(delta):
	wave_timer += delta
	get_input(delta)
	
	move_and_slide()
	
	var scaled_mag = 100 + constraint_magnitude * (abs(angle_difference(rotation - PI, position.angle_to_point(middle.position))) ** 8)
	middle.apply_force(Vector2.from_angle(rotation - PI) * min(scaled_mag, 1000))
	
	#var scaled_mag_2 = constraint_magnitude * (abs(angle_difference(position.angle_to_point(middle.position), middle.position.angle_to_point(tail.position))) ** 2)
	var scaled_mag_2 = 100 + constraint_magnitude * (abs(angle_difference(rotation - PI, position.angle_to_point(tail.position))) ** 8)
	tail.apply_force(Vector2.from_angle(position.angle_to_point(tail.position)) * min(scaled_mag_2, 1000))
	
	var scaled_mag_3 = 50 + constraint_magnitude * .5 * (abs(angle_difference(rotation - PI, middle.position.angle_to_point(tail2.position))) ** 8)
	tail2.apply_force(Vector2.from_angle(middle.position.angle_to_point(tail2.position)) * min(scaled_mag_3, 1000))
	
