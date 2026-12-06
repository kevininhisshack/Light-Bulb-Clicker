extends Control

@onready var menu_bulb: AnimatedSprite2D = $"Menu Bulb"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_play_pressed() -> void:
	$Options/Play.hide()
	menu_bulb.play("shatter")
	await menu_bulb.animation_finished
	$ColorRect.show()
	get_tree().change_scene_to_file("res://Assets/Scenes/Mains/game.tscn")
