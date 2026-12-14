class_name Pizza extends Area2D

@export var topping_resource: ToppingResource
@export var order_resource: OrderResource
@onready var pizza_cshape: CollisionShape2D = $CollisionShape2D
var pizza_shape : CircleShape2D
var pizza_area: float

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# CollisionShape2D > CircleShape2D > radius
	pizza_shape = pizza_cshape.shape
	pizza_area = pow(pizza_shape.radius, 2) * PI

# for game.gd label
func get_topping_area_pct(enum_top: ToppingResource.TOPPING) -> float:
	return topping_resource.get_topping_area(enum_top)/pizza_area * 100


func _on_body_entered(body: Node2D) -> void:
	if body is Topping:
		GameManager.add_score(body.TOPPING)
		topping_resource.set_topping_area(body.get_topping_area(), true, body.TOPPING)
		topping_resource.set_topping_area_pct(pizza_area, body.TOPPING)
		


func _on_body_exited(body: Node2D) -> void:
	if body is Topping:
		GameManager.minus_score(body.TOPPING)
		topping_resource.set_topping_area(body.get_topping_area(), false, body.TOPPING)
		topping_resource.set_topping_area_pct(pizza_area, body.TOPPING)
