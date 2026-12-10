class_name OrderBase extends Resource

enum THRESHOLD { BIG_EQUAL, SMALL_EQUAL }

@export var topping_want: ToppingResource.TOPPING
@export var min_threshold: float
@export var threshold: THRESHOLD
@export var is_done: bool


func compare(value: float) -> bool:
	match(threshold):
		THRESHOLD.BIG_EQUAL:   return value >= min_threshold
		THRESHOLD.SMALL_EQUAL: return value <= min_threshold
	return false


func random() -> void:	
	topping_want = ToppingResource.TOPPING.values().pick_random()
	threshold = THRESHOLD.values().pick_random()
	min_threshold = randf_range(0, 100)
