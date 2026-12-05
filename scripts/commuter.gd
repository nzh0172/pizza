class_name Commuter extends RigidBody2D

# drag commuters to board the train and try to squeeze as many as you can
# player must drag and hol
# how do i make it so that there's small inertia after drag release?
# two box. drag box A to box B (unmoved). when trying to drag box B it went to its start pos instead of current position after being moved by the box
# TODO: violent rotation shaking when a stationary object being moved by an object being dragged: when collision areas overlapped


var start: Vector2 = Vector2.ZERO

var drag_start: Vector2 = Vector2.ZERO
var drag_vector: Vector2 = Vector2.ZERO
var is_dragging: bool = false


func _ready() -> void:
	start = position
	linear_damp = 10.0
	angular_damp = 10.0

func _integrate_forces(state: PhysicsDirectBodyState2D) -> void:
	if is_stationary():
		for a in get_colliding_bodies():
			if a is Commuter:
				state.apply_force(-a.start)


func _process(_delta: float) -> void:
	if is_stationary():
		start = position	# If a stationary commuter is moved by a dragged commuter, update its start pos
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
	

func _on_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event.is_action_pressed("drag"):
		input_event.disconnect(_on_input_event)
		start_drag()


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_released("drag") and is_dragging:
		input_event.connect(_on_input_event)
		start_release()
