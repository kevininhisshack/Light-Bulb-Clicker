extends Control

@onready var panel: ColorRect = %Panel
@onready var labels: VBoxContainer = %Labels
@onready var name_label: Label = %"Name Label"
@onready var desc_label: Label = %"PopUp Desc Label"
@onready var price_label: Label = %"Price Label"
@onready var display_image: TextureRect = %"Display Image"
@onready var purchase_stream: AudioStreamPlayer = %"Purchase SFX"

@onready var pop_up_panel: ColorRect = %"PopUp Panel"
@onready var pop_up_name_label: Label = %"PopUp Name Label"
@onready var pop_up_desc_label: Label = %"PopUp Desc Label"
@onready var pop_up_price_label: Label = %"PopUp Price Label"
@onready var pop_up_display_image: TextureRect = %"PopUp Display Image"


@export var shown : bool
@export var panel_color := Color(0.0, 0.02, 0.125)
@export_range(0 , 1000000) var price := 0
@export var item_name := self.name
@export_multiline() var item_desc := "i'm a cool item"
@export var display_img := preload("res://Assets/Images/Other/shop item place holder.png")
@export var purchase_sfx := preload("res://Assets/Audio/SFX/item purchase.mp3")

func _ready() -> void:
	$"Pop Up".global_position = Vector2(551 , 324)
	set_values()

func set_values():
	panel.color = panel_color
	name_label.text = str(item_name)
	price_label.text = "  " + str(price)
	desc_label.text = str(item_desc)
	display_image.texture = display_img
	purchase_stream.stream = purchase_sfx
	
	pop_up_panel.color = panel.color
	pop_up_name_label.text = name_label.text
	pop_up_price_label.text = price_label.text
	pop_up_display_image.texture = display_image.texture
	visible = shown
