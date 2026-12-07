extends Node2D

var TOPPING : PackedScene = load("uid://dtvomsbcdm6a")

@onready var score_label: Label = $score_label
@onready var spawn: Marker2D = $spawn
@onready var timer: Timer = $Timer
@onready var target: Marker2D = $target

func spawn_toppings() -> void:
	var new_topping: Topping = TOPPING.instantiate()
	spawn.add_child(new_topping)
	var t = (target.position-spawn.position) * 10
	new_topping.apply_impulse(t)
	
	
func _ready() -> void:
	pass

func _process(_delta: float) -> void:
	score_label.text = str(GameManager.score)

func _on_timer_timeout() -> void:
	spawn_toppings()
