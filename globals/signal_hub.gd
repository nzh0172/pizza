extends Node

signal is_order_done
signal check_topping_coverage
signal update_topping_coverage(topping_area: float, add_else_minus: bool, pizza_area: float, enum_top: ToppingResource.TOPPING)

func emit_is_order_done() -> void:
	is_order_done.emit()

func emit_check_topping_coverage() -> void:
	check_topping_coverage.emit()

func emit_update_topping_coverage(topping_area: float, add_else_minus: bool, pizza_area: float, enum_top: ToppingResource.TOPPING) -> void:
	update_topping_coverage.emit(topping_area, add_else_minus, pizza_area, enum_top)
