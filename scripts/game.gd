extends Node2D

var TOPPING : PackedScene = load("uid://cii1hvjlhg33r")
@export var topping_resource: ToppingResource



@onready var score_label: Label = $score_label
@onready var spawn_tl: Marker2D = $spawn_tl
@onready var spawn_bl: Marker2D = $spawn_bl
@onready var spawn_tr: Marker2D = $spawn_tr
@onready var spawn_br: Marker2D = $spawn_br

@onready var timer: Timer = $Timer
@onready var target: Marker2D = $target

func spawn_toppings(spawn_marker: Marker2D) -> void:
	var new_topping: Topping = topping_resource.get_random_topping().instantiate()
	spawn_marker.add_child(new_topping)
	var t = (target.position-spawn_marker.position) * 10
	new_topping.apply_impulse(t)

	
func _ready() -> void:
	pass

func _process(_delta: float) -> void:
	score_label.text = str(GameManager.score)

func _on_timer_timeout() -> void:
	spawn_toppings(spawn_tl)
	spawn_toppings(spawn_bl)
	spawn_toppings(spawn_tr)
	spawn_toppings(spawn_br)
