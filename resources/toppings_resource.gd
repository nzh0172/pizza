class_name ToppingResource extends Resource

enum TOPPING { PINEAPPLE, PEPPERONI, OLIVE }

@export var top: Dictionary [TOPPING, PackedScene]
@export var top_score: Dictionary [TOPPING, int]
@export var top_area: Dictionary [TOPPING, float]
@export var top_pct: Dictionary [TOPPING, float]


func get_random_topping() -> PackedScene:
	var rand = randi_range(0, TOPPING.size()-1)
	return top.get(rand)

################# TOPPING AREA & PERCENTAGES ######################

func get_topping_area(enum_top: TOPPING) -> float:
	return top_area.get(enum_top)


func get_total_topping_area() -> float:
	var total_topping_area: float = 0.0
	for item in top_area:
		total_topping_area += top_area.values()[item]
	return total_topping_area
	

func set_topping_area(topping_area: float, add_else_minus: bool, enum_top: TOPPING) -> void:
	var new_topping_area: float
	if add_else_minus:
		new_topping_area = get_topping_area(enum_top) + topping_area
	else:
		new_topping_area = get_topping_area(enum_top) - topping_area
	top_area.set(enum_top, new_topping_area)


func calc_topping_area_pct(pizza_area: float, enum_top: TOPPING) -> float:
	return get_topping_area(enum_top)/(pizza_area*2) * 100 # pizza sprite is scaled by half visually
	

func get_topping_area_pct(enum_top: TOPPING) -> float:
	return top_pct.get(enum_top)
	
	
func set_topping_area_pct(pizza_area: float, enum_top: TOPPING) -> void:
	var pct = calc_topping_area_pct(pizza_area, enum_top)
	top_pct.set(enum_top, pct)
	
	
################# TOPPING SCORES ######################

func add_topping_score(enum_top: TOPPING) -> void:
	var current_score = get_topping_score(enum_top)
	top_score.set(enum_top, current_score + 1)
	
	
func minus_topping_score(enum_top: TOPPING) -> void:
	var current_score = get_topping_score(enum_top)
	top_score.set(enum_top, current_score - 1)
	
	
func get_topping_score(enum_top: TOPPING) -> int:
	return top_score.get(enum_top)
