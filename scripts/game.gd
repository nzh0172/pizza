extends Node2D

@export var topping_resource: ToppingResource

@onready var score_label: Label = $score_label
@onready var spawn_tl: Marker2D = $spawn_tl
@onready var spawn_bl: Marker2D = $spawn_bl
@onready var spawn_tr: Marker2D = $spawn_tr
@onready var spawn_br: Marker2D = $spawn_br
@onready var yellow_guy: Node2D = $"yellow guy"

@onready var timer: Timer = $Timer
@onready var target: Marker2D = $target


func spawn_toppings(spawn_marker: Marker2D) -> void:
	var new_topping: Topping = topping_resource.get_random_topping().instantiate()
	spawn_marker.add_child(new_topping)
	var t = (target.position-spawn_marker.position) * 10
	
	# Show the next spawn item for 1s before launching to pizza base
	new_topping.input_pickable = false
	new_topping.freeze = true
	new_topping.apply_impulse(Vector2.ZERO)
	
	await get_tree().create_timer(1.0).timeout
	
	new_topping.freeze = false
	new_topping.apply_impulse(t)
	new_topping.input_pickable = true


func _ready() -> void:
	pass


func _process(_delta: float) -> void:
	score_label.text = update_score_text()


func _on_timer_timeout() -> void:
	#spawn_toppings(spawn_tl)
	spawn_toppings(spawn_bl)
	#spawn_toppings(spawn_tr)
	#spawn_toppings(spawn_br)


func update_score_text() -> String:
	var text : String = ""
	for item in topping_resource.top_score.keys():
		text += "%s : %s\n" % [topping_resource.TOPPING.keys()[item], 
								topping_resource.top_score[item]]
	return text
