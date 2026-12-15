class_name Pizza extends Area2D

@export var topping_resource: ToppingResource
@onready var pizza_cshape: CollisionShape2D = $CollisionShape2D
var pizza_shape : CircleShape2D
var pizza_area: float

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# CollisionShape2D > CircleShape2D > radius
	pizza_shape = pizza_cshape.shape
	pizza_area = pow(pizza_shape.radius, 2) * PI
	#SignalHub.is_order_done.connect(_on_body_exited)


func _on_body_entered(body: Node2D) -> void:
	if body is Topping:
		#GameManager.add_score(body.TOPPING)
		SignalHub.emit_update_topping_coverage(body.get_topping_area(), true, pizza_area, body.TOPPING) # add
		SignalHub.emit_check_topping_coverage()


func _on_body_exited(body: Node2D) -> void:
	if body is Topping:
		#GameManager.minus_score(body.TOPPING)
		SignalHub.emit_update_topping_coverage(body.get_topping_area(), false, pizza_area, body.TOPPING) # minus
		SignalHub.emit_check_topping_coverage()
