class_name ToppingResource extends Resource

enum TOPPING { PINEAPPLE, PEPPERONI, OLIVE }

@export var top: Dictionary [TOPPING, PackedScene]
@export var top_score: Dictionary [TOPPING, int]

var val: int = 0

func get_random_topping() -> PackedScene:
	var rand = randi_range(0, TOPPING.size()-1)
	return top.get(rand)


func add_topping_score(enum_top: TOPPING) -> void:
	var current_score = get_topping_score(enum_top)
	top_score.set(enum_top, current_score + 1)
	
	
func minus_topping_score(enum_top: TOPPING) -> void:
	var current_score = get_topping_score(enum_top)
	top_score.set(enum_top, current_score - 1)
	
	
func get_topping_score(enum_top: TOPPING) -> int:
	return top_score.get(enum_top)
