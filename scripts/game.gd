extends Node2D

@export var topping_resource: ToppingResource


@onready var score_label: Label = $score_label
@onready var order_label: Label = $order_label
@onready var spawn_tl: Marker2D = $spawn_tl
@onready var spawn_bl: Marker2D = $spawn_bl
@onready var spawn_tr: Marker2D = $spawn_tr
@onready var spawn_br: Marker2D = $spawn_br
@onready var yellow_guy: Node2D = $"yellow guy"
@onready var despawn_area: Area2D = $despawn_area
@onready var cursor_aoe: Area2D = $cursor_aoe
@onready var pizza: Pizza = $pizza

@onready var timer: Timer = $Timer
@onready var target: Marker2D = $target

var apply_aoe: bool = false
var new_orders: Array[OrderBase]
var new_game_session: GameSession


func spawn_toppings(spawn_marker: Marker2D) -> void:
	var new_topping: Topping = topping_resource.get_random_topping().instantiate()
	spawn_marker.add_child(new_topping)
	var t = (target.position-spawn_marker.position) * 10
	
	# Show the next spawn item for 1s before launching to pizza base
	new_topping.input_pickable = false
	new_topping.freeze = true
	new_topping.apply_impulse(Vector2.ZERO)
	
	await get_tree().create_timer(1.0).timeout
	
	# Avoid race condition between await timer and clear topping
	if not is_instance_valid(new_topping): return
	
	new_topping.freeze = false
	new_topping.apply_impulse(t)
	new_topping.input_pickable = true


func _ready() -> void:
	apply_aoe = false
	SignalHub.is_order_done.connect(update_order_label_on_order_complete)
	new_game_session = GameSession.new()
	new_orders = new_game_session.new_orders
	add_child(new_game_session)


func _process(_delta: float) -> void:
	score_label.text = update_score_text()
	order_label.text = update_order_label()
	cursor_aoe.position = get_global_mouse_position()


func _on_timer_timeout() -> void:
	#spawn_toppings(spawn_tl)
	spawn_toppings(spawn_bl)
	#spawn_toppings(spawn_tr)
	#spawn_toppings(spawn_br)
	


func _on_despawn_area_body_entered(body: Node2D) -> void:
	if body is Topping: body.queue_free()


func _on_cursor_aoe_body_entered(body: RigidBody2D) -> void:
	if body is Topping and apply_aoe: 
		body.apply_impulse(Vector2(1000,1000))


func update_score_text() -> String:
	var text : String = ""
	for item in new_game_session.top_score.keys():
		text += "%s : %s\n" % [topping_resource.TOPPING.keys()[item], 
								new_game_session.top_score[item]]
	text += "apply_aoe: %s\n" % str(apply_aoe)
	for item in new_game_session.top_area.keys():
		text += "%s : %.2f\n" % [topping_resource.TOPPING.keys()[item], 
								new_game_session.top_area[item]]
	for item in new_game_session.top_area.keys():
		text += "%s : %.2f%%\n" % [topping_resource.TOPPING.keys()[item], 
								new_game_session.get_topping_area_pct(item)]
	return text

		
func _unhandled_key_input(event: InputEvent) -> void:
	apply_aoe = false if event.is_action_released("space") else true
	

func update_order_label() -> String:
	var text : String = new_game_session.print_order_multiple(new_orders)
	return text


func update_order_label_on_order_complete() -> void:
	# Delete all instances of toppings
	call_deferred("clear")
	print("test")
	
	# Get the updated new orders from game session's is_order_done
	new_game_session.clear_order() # TODO: it doesnt reset, went negative
	new_orders = new_game_session.new_orders
	#SignalHub.is_order_done.disconnect(update_order_label_on_order_complete)

	

func clear() -> void:
	for body in spawn_bl.get_children():
		if body is Topping:
			body.queue_free()
