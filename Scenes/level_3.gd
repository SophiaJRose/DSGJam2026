extends Node2D

var endText

func _ready():
	endText = get_node("/root/Level3/EndText")

func _on_flag_level_exit():
	endText.visible = true
