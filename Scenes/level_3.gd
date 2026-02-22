extends Node2D

@onready var endText = get_node("/root/Level3/EndText")
@onready var tree = get_tree()

func _unhandled_input(event):
	if event.is_action_pressed("Quit"):
		tree.root.propagate_notification(NOTIFICATION_WM_CLOSE_REQUEST)
		tree.quit()

func _on_flag_level_exit():
	endText.visible = true
