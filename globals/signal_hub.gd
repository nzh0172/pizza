extends Node

signal is_order_done()

func emit_is_order_done() -> void: 
	is_order_done.emit()
