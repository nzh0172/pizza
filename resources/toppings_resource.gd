class_name ToppingResource extends Resource

enum TOPPING { PINEAPPLE, PEPPERONI, OLIVE }

@export var top: Dictionary [TOPPING, PackedScene]
@export var top_score: Dictionary [TOPPING, int]
@export var top_area: Dictionary [TOPPING, float]
@export var top_pct: Dictionary [TOPPING, float]
@export var top_icon_ui: Dictionary [TOPPING, Texture]


func get_random_topping() -> PackedScene:
	var rand = randi_range(0, TOPPING.size()-1)
	return top.get(rand)
