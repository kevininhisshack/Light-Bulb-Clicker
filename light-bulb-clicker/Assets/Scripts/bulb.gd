extends TextureButton


func _ready() -> void:
	var img := Image.load_from_file("res://Assets/Images/Other/Bulb bitmap.png")
	var bm := BitMap.new()
	img.flip_y()
	bm.create_from_image_alpha(img)
	texture_click_mask = bm


func _process(delta: float) -> void:
	pass


func _on_mouse_entered() -> void:
	var tween := create_tween()
	tween.tween_property(self , "scale" , Vector2(0.515 , 0.515) , 0.2)


func _on_mouse_exited() -> void:
	var tween := create_tween()
	tween.tween_property(self , "scale" , Vector2(0.5 , 0.5) , 0.5)


func _on_button_down() -> void:
	var tween := create_tween()
	tween.tween_property(self , "scale" , Vector2(0.53 , 0.53) , 0.1)


func _on_button_up() -> void:
	var tween := create_tween()
	tween.tween_property(self , "scale" , Vector2(0.5 , 0.5) , 0.15)
	_on_mouse_entered()
