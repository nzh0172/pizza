extends Control

const TOPPINGS_RESOURCE = preload("uid://cwftxan6negac")
@onready var v_box_container: VBoxContainer = $MarginContainer/VBoxContainer

@onready var pb_pineapple_ui: HBoxContainer = $MarginContainer/VBoxContainer/PB_Pineapple
@onready var pb_pepperoni_ui: HBoxContainer = $MarginContainer/VBoxContainer/PB_Pepperoni
@onready var pb_olive_ui: HBoxContainer = $MarginContainer/VBoxContainer/PB_Olive

@onready var pb_pineapple: ProgressBar = $MarginContainer/VBoxContainer/PB_Pineapple/ProgressBar
@onready var pb_pepperoni: ProgressBar = $MarginContainer/VBoxContainer/PB_Pepperoni/ProgressBar
@onready var pb_olive: ProgressBar = $MarginContainer/VBoxContainer/PB_Olive/ProgressBar

const PROGRESS_BAR = preload("uid://bh8ai31jyf2vn")

## Make all topping progress bar, but only show the one in order
## Or use tags to show only the top in order

func _ready() -> void:
	SignalHub.update_topping_progress_bar.connect(update_topping_progress_bar)
	SignalHub.show_topping_progress_bar.connect(show_topping_progress_bar)
	
	# Use group for each progress bar
	for item in ToppingResource.TOPPING.values():
		var new_p: ProgressBarTop = PROGRESS_BAR.instantiate()
		v_box_container.add_child(new_p)
		new_p.set_icon(item)
		new_p.name = "PB_" + TOPPINGS_RESOURCE.TOPPING.find_key(item)
		add_to_group("PB")
		new_p.hide()
	pass


func update_topping_progress_bar(top_pct: Dictionary[ToppingResource.TOPPING, float]) -> void:
	var child = v_box_container.get_children()
	for item in child:
		if item is ProgressBarTop:
			if item.name == "PB_PINEAPPLE":
				item.set_progress_value(top_pct[0])
			if item.name == "PB_PEPPERONI":
				item.set_progress_value(top_pct[1])
			if item.name == "PB_OLIVE":
				item.set_progress_value(top_pct[2])
		pass


func show_topping_progress_bar(available_top: Array, progress_limit: Dictionary[ToppingResource.TOPPING, float], progress_threshold: Dictionary[ToppingResource.TOPPING, OrderBase.THRESHOLD]) -> void:	
	var child = v_box_container.get_children()
	for item in child:
		if item is ProgressBarTop:
			if item.name == "PB_PINEAPPLE" and ToppingResource.TOPPING.PINEAPPLE in available_top:
				item.show()
				item.set_limit_bar(progress_limit[0], progress_threshold[0])
			elif item.name == "PB_PEPPERONI" and ToppingResource.TOPPING.PEPPERONI in available_top:
				item.show()
				item.set_limit_bar(progress_limit[1], progress_threshold[1])
			elif item.name == "PB_OLIVE" and ToppingResource.TOPPING.OLIVE in available_top:
				item.show()
				item.set_limit_bar(progress_limit[2], progress_threshold[2])
			else:
				item.hide()
		pass	
	pass
