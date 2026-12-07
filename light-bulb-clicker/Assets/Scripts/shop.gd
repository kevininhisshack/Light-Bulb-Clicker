extends Control

# current goal : coding shop items


var displayed := false

func _ready() -> void:
	_on_shop_pressed()

func _on_shop_pressed() -> void:
	displayed = not displayed
	if (displayed == false) : $AnimationPlayer.play("slide out")
	else : $AnimationPlayer.play("slide in")
