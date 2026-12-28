extends Node

signal is_order_done
signal check_topping_coverage
signal update_topping_coverage(topping_area: float, add_else_minus: bool, pizza_area: float, enum_top: ToppingResource.TOPPING)
signal show_topping_progress_bar(available_top: Array, progress_limit: Dictionary[ToppingResource.TOPPING, float], 
								 progress_threshold: Dictionary[ToppingResource.TOPPING, OrderBase.THRESHOLD])
signal update_topping_progress_bar(top_pct: Dictionary[ToppingResource.TOPPING, float])

func emit_is_order_done() -> void:
	is_order_done.emit()

func emit_check_topping_coverage() -> void:
	check_topping_coverage.emit()

func emit_update_topping_coverage(topping_area: float, add_else_minus: bool, pizza_area: float, enum_top: ToppingResource.TOPPING) -> void:
	update_topping_coverage.emit(topping_area, add_else_minus, pizza_area, enum_top)

func emit_show_topping_progress_bar(available_top: Array, progress_limit: Dictionary[ToppingResource.TOPPING, float], progress_threshold: Dictionary[ToppingResource.TOPPING, OrderBase.THRESHOLD]) -> void:
	show_topping_progress_bar.emit(available_top, progress_limit, progress_threshold)

func emit_update_topping_progress_bar(top_pct: Dictionary[ToppingResource.TOPPING, float]) -> void:
	update_topping_progress_bar.emit(top_pct)
