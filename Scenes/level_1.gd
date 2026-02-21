extends Node2D

func _on_flag_level_exit():
	get_tree().change_scene_to_file("res://Scenes/level_2.tscn")
