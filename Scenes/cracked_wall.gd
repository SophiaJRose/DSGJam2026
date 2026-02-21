extends StaticBody2D

var health = 60

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if health == 0:
		$Sprite2D.texture.pause = false
		$CollisionShape2D.disabled = true

func takeDamage():
	health -= 1
