extends Area2D

signal levelExit

func _on_body_entered(body):
	if body.is_in_group("Player"):
		levelExit.emit()
