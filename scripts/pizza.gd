class_name Pizza extends Area2D

@export var topping_resource: ToppingResource
@onready var pizza_cshape: CollisionShape2D = $CollisionShape2D
var pizza_shape : CircleShape2D
var pizza_area: float

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# CollisionShape2D > CircleShape2D > radius
	pizza_shape = pizza_cshape.shape
	pizza_area = pizza_shape.radius


func _on_body_entered(body: Node2D) -> void:
	if body is Topping:
		GameManager.add_score(body.TOPPING)
		topping_resource.set_topping_area_percentage(pizza_area, body.get_topping_area(), body.TOPPING)
		print(body.TOPPING, ": ", topping_resource.get_topping_area_percentage(body.TOPPING))


func _on_body_exited(body: Node2D) -> void:
	if body is Topping:
		GameManager.minus_score(body.TOPPING)
	
