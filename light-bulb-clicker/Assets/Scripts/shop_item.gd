extends Control



@export var shown : bool
@export_range(0 , 1000000) var price : int
@export var item_name : String
@export var img : CompressedTexture2D
@export var purchase_sfx : AudioStream

var values := [ shown , item_name , price , img , purchase_sfx ]

func _ready() -> void:
	pass
