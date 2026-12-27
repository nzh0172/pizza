extends Control

const TOPPINGS_RESOURCE = preload("uid://cwftxan6negac")

@onready var pb_pineapple_ui: HBoxContainer = $MarginContainer/VBoxContainer/PB_Pineapple
@onready var pb_pepperoni_ui: HBoxContainer = $MarginContainer/VBoxContainer/PB_Pepperoni
@onready var pb_olive_ui: HBoxContainer = $MarginContainer/VBoxContainer/PB_Olive

@onready var pb_pineapple: ProgressBar = $MarginContainer/VBoxContainer/PB_Pineapple/ProgressBar
@onready var pb_pepperoni: ProgressBar = $MarginContainer/VBoxContainer/PB_Pepperoni/ProgressBar
@onready var pb_olive: ProgressBar = $MarginContainer/VBoxContainer/PB_Olive/ProgressBar

## Make all topping progress bar, but only show the one in order
## Or use tags to show only the top in order


func _ready() -> void:
	SignalHub.update_topping_progress_bar.connect(update_topping_progress_bar)
	SignalHub.show_topping_progress_bar.connect(show_topping_progress_bar)
	pass


func update_topping_progress_bar(top_pct: Dictionary[ToppingResource.TOPPING, float]) -> void:
	pb_pineapple.value = top_pct[0]
	pb_pepperoni.value = top_pct[1]
	pb_olive.value     = top_pct[2]


func show_topping_progress_bar(available_top: Array) -> void:
	if ToppingResource.TOPPING.PINEAPPLE in available_top: pb_pineapple_ui.show()
	else: pb_pineapple_ui.hide()
	
	if ToppingResource.TOPPING.PEPPERONI in available_top: pb_pepperoni_ui.show()
	else: pb_pepperoni_ui.hide()
	
	if ToppingResource.TOPPING.OLIVE in available_top: pb_olive_ui.show()
	else: pb_olive_ui.hide()
	pass
