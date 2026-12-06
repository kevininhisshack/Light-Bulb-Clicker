extends Node

var shattered_bulb_pressed := false

func _ready() -> void:
	await get_tree().create_timer(2.0).timeout
	$ColorRect.queue_free()


func _on_shattered_bulb_pressed() -> void:
	var rotate_direction := randf_range(10.0 , -10.0)
	var tween := create_tween()
	tween.tween_property($"Shattered Bulb" , "rotation" , rotate_direction , 1.0)
	
	if (shattered_bulb_pressed == false) :
		shattered_bulb_pressed = true
		$"Shattered Bulb/Shatter Piece".queue_free()
		$"Shattered Bulb/CPUParticles2D".emitting = true
		await get_tree().create_timer(5).timeout
		$"Shattered Bulb/CPUParticles2D".hide()
