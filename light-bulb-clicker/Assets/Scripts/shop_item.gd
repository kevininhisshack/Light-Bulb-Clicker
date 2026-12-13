extends Control

@onready var panel: ColorRect = %Panel
@onready var labels: VBoxContainer = %Labels
@onready var name_label: Label = %"Name Label"
@onready var desc_label: Label = %"Desc Label"
@onready var price_label: Label = %"Price Label"
@onready var display_image: TextureRect = %"Display Image"
@onready var purchase_stream: AudioStreamPlayer = %"Purchase SFX"


@export var shown : bool
@export var panel_color := Color(0.0, 0.02, 0.125)
@export_range(0 , 1000000) var price := 0
@export var item_name := self.name
@export_multiline() var item_desc := "i'm a cool item"
@export var display_img := preload("res://Assets/Images/Other/shop item place holder.png")
@export var purchase_sfx := preload("res://Assets/Audio/SFX/item purchase.mp3")

func _ready() -> void:
	set_values()

func set_values():
	panel.color = panel_color
	name_label.text = str(item_name)
	price_label.text = "  " + str(price)
	desc_label.text = str(item_desc)
	display_image.texture = display_img
	purchase_stream.stream = purchase_sfx
	visible = shown
