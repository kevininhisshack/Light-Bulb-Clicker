extends Control

var items := {
	"spare bulb" : {"visible" : true , "price" : 0 , "display" : "res://Assets/Images/Sprites/icon.svg" , "purchase" : "res://Assets/Audio/SFX/damage.mp3" } ,
}

var displayed := false

func _ready() -> void:
	_on_shop_pressed()
	
	for item in items :
		var item_instance := preload("res://Assets/Scenes/Subs/shop_item.tscn").instantiate()
		
		# var key : Dictionary = items[item]
		# var values := [ item , key["visible"] , key["price"] , key["display"] , key["purchase"] ]
		
		$Panel/VScrollBar/Items.add_child(item_instance)
		print(item_instance.values)

func _on_shop_pressed() -> void:
	displayed = not displayed
	if (displayed == false) : $AnimationPlayer.play("slide out")
	else : $AnimationPlayer.play("slide in")
