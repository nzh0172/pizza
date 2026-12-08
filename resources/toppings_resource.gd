class_name ToppingResource extends Resource

enum TOPPING { PINEAPPLE, PEPPERONI }
@export var top: Dictionary [TOPPING, PackedScene]

func get_random_topping() -> PackedScene:
	var rand = randi_range(TOPPING.PINEAPPLE, TOPPING.PEPPERONI)
	return top.get(rand)
