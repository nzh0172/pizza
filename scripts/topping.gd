class_name Topping extends RigidBody2D

# Define unique type of class Topping using our predefined enums
@export var TOPPING: ToppingResource.TOPPING
@onready var collision_area: CollisionShape2D = $CollisionShape2D

var start: Vector2 = Vector2.ZERO

var drag_start: Vector2 = Vector2.ZERO
var drag_vector: Vector2 = Vector2.ZERO
var is_dragging: bool = false
var is_apply_aoe: bool = false


func _ready() -> void:
	start = position
	linear_damp = 10.0
	angular_damp = 10.0

# need this to make it somehow work
func _integrate_forces(_state: PhysicsDirectBodyState2D) -> void:
	pass

 
func _process(_delta: float) -> void:
	if is_stationary():
		start = position	# If a stationary topping is moved by a dragged topping, update its start pos
		#move_and_collide(Vector2.ZERO)
	if is_dragging: handle_drag()


func handle_drag() -> void:
	drag_vector = get_global_mouse_position() - drag_start
	position = start + drag_vector
	linear_velocity = - (start - transform.origin)


func start_drag() -> void:
	is_dragging = true
	drag_start = get_global_mouse_position()


func start_release() -> void:
	is_dragging = false
	

func is_stationary() -> bool:
	return start != position and !is_dragging
	

func get_topping_area() -> float:
	var topping_shape: CircleShape2D = collision_area.shape
	return pow(topping_shape.radius, 2) * PI
	

func _on_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event.is_action_pressed("drag"):
		input_event.disconnect(_on_input_event)
		start_drag()


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_released("drag") and is_dragging:
		input_event.connect(_on_input_event)
		start_release()


func _on_body_entered(_body: Node) -> void:
	pass
