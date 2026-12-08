class_name Pizza extends Area2D

@export var topping_resource: ToppingResource

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


func _on_body_entered(body: Node2D) -> void:
	if body is Topping:
		GameManager.add_score(body.TOPPING)


func _on_body_exited(body: Node2D) -> void:
	if body is Topping:
		GameManager.minus_score(body.TOPPING)
	
