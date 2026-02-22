extends Node2D

@onready var tree = get_tree()

func _unhandled_input(event):
	if event.is_action_pressed("Quit"):
		tree.root.propagate_notification(NOTIFICATION_WM_CLOSE_REQUEST)
		tree.quit()

func _on_flag_level_exit():
	get_tree().change_scene_to_file("res://Scenes/level_2.tscn")
