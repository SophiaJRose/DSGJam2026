extends Area2D

var player
var exitTimer = -1
signal levelExit

func _process(delta):
	if player:
		if player.scale.x == 1 and player.scale.y == 1:
			if exitTimer == -1:
				exitTimer = 15
			else:
				exitTimer -= 1
			if exitTimer == 0:
				levelExit.emit()

func _on_body_entered(body):
	if body.is_in_group("Player"):
		player = body
		
func _on_body_exited(body):
	if body.is_in_group("Player"):
		player = null
		exitTimer = -1
