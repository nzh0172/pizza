class_name GameSession extends Node

var topping_resource: ToppingResource = load("res://resources/toppings_resource.tres")

var top_score: Dictionary [ToppingResource.TOPPING, int]
var top_area: Dictionary [ToppingResource.TOPPING, float]
var top_pct: Dictionary [ToppingResource.TOPPING, float]

var new_orders: Array[OrderBase]
var orders_completed: int

######################### GAME SESSION #############################

func _init() -> void:
	for topping in ToppingResource.TOPPING.values():
		top_score[topping] = 0
		top_area[topping] = 0.0
		top_pct[topping] = 0.0
	
	new_orders = create_order_multiple()


func _ready() -> void:
	SignalHub.check_topping_coverage.connect(is_order_done)
	SignalHub.update_topping_coverage.connect(update_topping_coverage)


################# TOPPING AREA & PERCENTAGES ######################

func update_topping_coverage(topping_area: float, add_else_minus: bool, pizza_area: float, enum_top: ToppingResource.TOPPING) -> void:
	set_topping_area(topping_area, add_else_minus, enum_top)
	set_topping_area_pct(pizza_area, enum_top)
	SignalHub.emit_update_topping_progress_bar(top_pct)


func clear_order() -> void:
	for topping in ToppingResource.TOPPING.values():
		top_score[topping] = 0
		top_area[topping] = 0.0
		top_pct[topping] = 0.0
		
	#new_orders.clear()


func get_topping_area(enum_top: ToppingResource.TOPPING) -> float:
	return top_area.get(enum_top)


func get_total_topping_area() -> float:
	var total_topping_area: float = 0.0
	for item in top_area:
		total_topping_area += top_area.values()[item]
	return total_topping_area
	

func set_topping_area(topping_area: float, add_else_minus: bool, enum_top: ToppingResource.TOPPING) -> void:
	var new_topping_area: float
	if add_else_minus:
		new_topping_area = get_topping_area(enum_top) + topping_area
	else:
		new_topping_area = get_topping_area(enum_top) - topping_area
		
	if new_topping_area < 0: new_topping_area = 0
	
	top_area.set(enum_top, new_topping_area)


func calc_topping_area_pct(pizza_area: float, enum_top: ToppingResource.TOPPING) -> float:
	return get_topping_area(enum_top)/(pizza_area) * 100
	

func get_topping_area_pct(enum_top: ToppingResource.TOPPING) -> float:
	return top_pct.get(enum_top)
	
	
func set_topping_area_pct(pizza_area: float, enum_top: ToppingResource.TOPPING) -> void:
	var pct = calc_topping_area_pct(pizza_area, enum_top)
	top_pct.set(enum_top, pct)
	
	
################# TOPPING SCORES ######################

func add_topping_score(enum_top: ToppingResource.TOPPING) -> void:
	var current_score = get_topping_score(enum_top)
	top_score.set(enum_top, current_score + 1)
	
	
func minus_topping_score(enum_top: ToppingResource.TOPPING) -> void:
	var current_score = get_topping_score(enum_top)
	top_score.set(enum_top, current_score - 1)
	
	
func get_topping_score(enum_top: ToppingResource.TOPPING) -> int:
	return top_score.get(enum_top)


################# ORDERS ######################


func is_target_pct_reached(min_threshold: float, threshold: OrderBase.THRESHOLD ,enum_top: ToppingResource.TOPPING) -> bool:
	var pct: float = get_topping_area_pct(enum_top)
	if threshold == OrderBase.THRESHOLD.BIG_EQUAL:
		return pct >= min_threshold
	return pct <= min_threshold


func is_order_done() -> bool:
	var total_topping: int = new_orders.size()
	var current_topping: int = 0
		
	for i in range(new_orders.size()):
		var new_order_topping_want = new_orders[i].topping_want
		var new_order_threshold  =   new_orders[i].threshold
		var new_order_min_threshold =  new_orders[i].min_threshold
		
		if is_target_pct_reached(new_order_min_threshold, new_order_threshold, new_order_topping_want):
			current_topping += 1

			
	if total_topping == current_topping:
		clear_order()
		new_orders = create_order_multiple()
		SignalHub.emit_is_order_done()
		return true
		
	return false
	

# Single topping
#func create_order() -> OrderBase:
	#var new_order: OrderBase = OrderBase.new()
	#new_order.random()
	#return new_order
	

# Multiple topping
func create_order_multiple() -> Array[OrderBase]:
	var new_order_arr: Array[OrderBase]
	var available_top: Array = ToppingResource.TOPPING.values()
	var available_top_ui: Array
	var progress_limit_ui: Dictionary[ToppingResource.TOPPING, float]
	var progress_threshold_ui: Dictionary[ToppingResource.TOPPING, OrderBase.THRESHOLD]
		
	for i in range(2):
		var o: OrderBase = OrderBase.new()
		
		# avoid duplicate toppings
		if o.topping_want in available_top:
			o.random_value()
			o.random_topping(available_top)
			available_top.pop_at(o.topping_want)
			available_top_ui.append(o.topping_want)
			progress_limit_ui.set(o.topping_want, o.min_threshold)
			progress_threshold_ui.set(o.topping_want, o.threshold)

			new_order_arr.append(o)
	
	SignalHub.emit_show_topping_progress_bar(available_top_ui, progress_limit_ui, progress_threshold_ui)
			
	available_top = ToppingResource.TOPPING.values() # reset available top
	available_top_ui.clear()
	progress_limit_ui.clear()
	progress_threshold_ui.clear()
	
	return new_order_arr
	

func create_order_text() -> void:
	pass
	

func remove_single_topping(topping_idx : int) -> void:
	new_orders.remove_at(topping_idx)


func print_order(new_order: OrderBase) -> void:
	var new_order_topping_want = ToppingResource.TOPPING.find_key(new_order.topping_want)
	var new_order_threshold  =   OrderBase.THRESHOLD.find_key(new_order.threshold)
	var new_order_min_threshold =  new_order.min_threshold
	print("%s: %s: %.2f" % [new_order_topping_want, new_order_threshold, new_order_min_threshold])


func print_order_multiple(new_order: Array[OrderBase]) -> String:
	var text: String = "ORDER\n"
	#print("ORDER")
	for i in range(new_order.size()):
		var new_order_topping_want = ToppingResource.TOPPING.find_key(new_order[i].topping_want)
		var new_order_threshold  =   OrderBase.THRESHOLD.find_key(new_order[i].threshold)
		var new_order_min_threshold =  new_order[i].min_threshold
		#print("%s: %s: %.2f" % [new_order_topping_want, new_order_threshold, new_order_min_threshold])
		text += "%s: %s: %.2f\n" % [new_order_topping_want, new_order_threshold, new_order_min_threshold]
	return text
