class_name ToppingResource extends Resource

enum TOPPING { PINEAPPLE, PEPPERONI, OLIVE }

@export var top: Dictionary [TOPPING, PackedScene]
@export var top_score: Dictionary [TOPPING, int]
@export var top_area: Dictionary [TOPPING, float]


func get_random_topping() -> PackedScene:
	var rand = randi_range(0, TOPPING.size()-1)
	return top.get(rand)


func get_topping_area_percentage(enum_top: TOPPING) -> float:
	return top_area.get(enum_top)


func get_total_topping_area() -> float:
	var total_topping_area: float = 0.0
	for item in top_area:
		total_topping_area += top_area.values()[item]
	return total_topping_area
	

func set_topping_area_percentage(pizza_area: float, topping_area: float, enum_top: TOPPING) -> void:
	var pct : float = 0.0
	var new_topping_area: float = get_topping_area_percentage(enum_top) + topping_area
	var total_topping_area: float = get_total_topping_area()
	pct = abs(new_topping_area-total_topping_area) / pizza_area * 100
	top_area.set(enum_top, pct)


func add_topping_score(enum_top: TOPPING) -> void:
	var current_score = get_topping_score(enum_top)
	top_score.set(enum_top, current_score + 1)
	
	
func minus_topping_score(enum_top: TOPPING) -> void:
	var current_score = get_topping_score(enum_top)
	top_score.set(enum_top, current_score - 1)
	
	
func get_topping_score(enum_top: TOPPING) -> int:
	return top_score.get(enum_top)
