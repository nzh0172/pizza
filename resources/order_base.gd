class_name OrderBase extends Resource

enum THRESHOLD { BIG_EQUAL, SMALL_EQUAL }

@export var topping_want: ToppingResource.TOPPING
@export var min_threshold: float
@export var threshold: THRESHOLD
@export var is_done: bool


func random_value() -> void:	
	#topping_want = ToppingResource.TOPPING.values().pick_random()
	threshold = THRESHOLD.values().pick_random()
	min_threshold = randf_range(10, 50)


func random_topping(top: Array) -> void:
	topping_want = top.pick_random()
