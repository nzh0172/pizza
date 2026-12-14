class_name OrderResource extends Resource

@export var topping_resource: ToppingResource
@export var order_base: OrderBase

'''
make list of orders with varying toppings

i want pinepple pizza with lots of pineapple
i want pinepple pizza without a pineapple
can you make a diet pizza
my brother hates olive can you take that out
can i have a pepperoni pizza

'''

func is_target_pct_reached(min_threshold: float, enum_top: ToppingResource.TOPPING) -> bool:
	var pct: float = topping_resource.get_topping_area_pct(enum_top)
	return pct >= min_threshold


func is_order_done(new_order: Array[OrderBase]) -> bool:
	for i in range(new_order.size()):
		var new_order_topping_want = new_order[i].topping_want
		#var new_order_threshold  =   OrderBase.THRESHOLD.find_key(new_order[i].threshold)
		var new_order_min_threshold =  new_order[i].min_threshold
		if is_target_pct_reached(new_order_min_threshold, new_order_topping_want):
			SignalHub.emit_is_order_done()
			return true
		#print(is_target_pct_reached(new_order_min_threshold, new_order_topping_want), new_order[i].compare(new_order_min_threshold))

	return false
	

# Single topping
func create_order() -> OrderBase:
	var new_order: OrderBase = OrderBase.new()
	new_order.random()
	#print_order(new_order)
	return new_order
	

# Multiple topping
func create_order_multiple() -> Array[OrderBase]:
	var new_order_arr: Array[OrderBase]
	for i in range(2):
		var o: OrderBase = OrderBase.new()
		o.random()
		new_order_arr.append(o)
	#print_order_multiple(new_order_arr)
	return new_order_arr
	

func create_order_text() -> void:
	pass
	

func remove_order() -> void:
	pass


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
