extends Control

var displayed := false

func _ready() -> void:
	_on_shop_pressed()

func _on_shop_pressed() -> void:
	displayed = not displayed
	if (displayed == false) : $AnimationPlayer.play("slide in")
	else : $AnimationPlayer.play("slide out")
