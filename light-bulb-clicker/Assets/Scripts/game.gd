extends Node

var shattered_bulb_presses := 0
@onready var shop: Control = $Shop

func _ready() -> void:
	await get_tree().create_timer(2.0).timeout
	shop.position.x = 1000
	$ColorRect.queue_free()
	var shop_tween := create_tween()


func _on_shattered_bulb_pressed() -> void:
	var rotate_direction := randf_range(-0.2 , 0.2)
	var bulb_tween := create_tween()
	bulb_tween.tween_property($"Shattered Bulb" , "rotation" , rotate_direction , 0.1)
	
	if (shattered_bulb_presses == 0) :
		shattered_bulb_presses += 1
		$"Shattered Bulb/Shatter Piece".queue_free()
		$"Shattered Bulb/Shatter Particle".emitting = true
	
	elif (shattered_bulb_presses == 1) :
		shattered_bulb_presses += 1
		$"Shattered Bulb".queue_free()
		$"Bulb Particle".emitting = true
		await get_tree().create_timer(3).timeout
		$"Bulb Particle".queue_free()
		var shop_tween := create_tween()
		shop_tween.tween_property(shop , "position" , Vector2(868 , 0) , 1.0)
		await get_tree().create_timer(3).timeout
