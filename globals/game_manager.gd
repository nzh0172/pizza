extends Node

var topping_resource: ToppingResource = load("res://resources/toppings_resource.tres")


func add_score(enum_top: ToppingResource.TOPPING) -> void:
	topping_resource.add_topping_score(enum_top)


func minus_score(enum_top: ToppingResource.TOPPING) -> void:
	topping_resource.minus_topping_score(enum_top)
