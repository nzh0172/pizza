class_name ProgressBarTop extends Control

@export var TOPPING_RESOURCE: ToppingResource
@onready var topping_icon: TextureRect = $ToppingIcon
@onready var progress_limit_bar: TextureProgressBar = $TextureProgressBar/ProgressLimitBar
@onready var progress_bar: TextureProgressBar = $TextureProgressBar
var PROGRESS_LIMIT_BIG = load("uid://bu0kkwm1v5ptm")
var PROGRESS_LIMIT_SMALL = load("uid://cccmkw62ufuaw")


func _ready() -> void:
	progress_bar.value = 0.0
	pass


# 0 - 192 px: Progress offset from 0% to 100%
func set_limit_bar(progress_val: float, progress_threshold: OrderBase.THRESHOLD) -> void:
	progress_val /= 100
	progress_limit_bar.texture_progress_offset = lerp(Vector2.ZERO, Vector2(192,0), progress_val)
	if progress_threshold == OrderBase.THRESHOLD.BIG_EQUAL:
		progress_limit_bar.texture_progress = PROGRESS_LIMIT_BIG
	else:
		progress_limit_bar.texture_progress = PROGRESS_LIMIT_SMALL
	

func set_icon(icon: int) -> void:
	topping_icon.texture = TOPPING_RESOURCE.top_icon_ui[icon]


func set_progress_value(val: float) -> void:
	progress_bar.value = val
