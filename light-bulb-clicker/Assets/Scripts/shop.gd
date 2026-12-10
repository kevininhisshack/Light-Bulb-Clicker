@tool
extends Control

@onready var items: GridContainer = $Panel/VScrollBar/Items

@export var items_array := []

var displayed := false

func _ready() -> void:
	_on_shop_pressed()
	items_array = items.get_children()
	print(items_array)

func _on_shop_pressed() -> void:
	displayed = not displayed
	if (displayed == false) : $AnimationPlayer.play("slide out")
	else : $AnimationPlayer.play("slide in")
