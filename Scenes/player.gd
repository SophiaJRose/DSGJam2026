extends Node2D

var growMode: bool = true
var baseSpeed = 0.05

const originalSize = 32
const minScale = 0.2

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.

func _unhandled_input(event):
	if event.is_action_pressed("Switch"):
		growMode = !growMode
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	var growShrinkSpeed = baseSpeed
	if Input.is_action_pressed("Faster"):
		growShrinkSpeed = baseSpeed * 2
	if Input.is_action_pressed("Scale Left"):
		if growMode:
			scale.x += growShrinkSpeed
			position.x -= (originalSize * growShrinkSpeed) / 2
		elif scale.x > minScale:
			scale.x -= growShrinkSpeed
			position.x += (originalSize * growShrinkSpeed) / 2
	if Input.is_action_pressed("Scale Right"):
		if growMode:
			scale.x += growShrinkSpeed
			position.x += (originalSize * growShrinkSpeed) / 2
		elif scale.x > minScale:
			scale.x -= growShrinkSpeed
			position.x -= (originalSize * growShrinkSpeed) / 2
	if Input.is_action_pressed("Scale Up"):
		if growMode:
			scale.y += growShrinkSpeed
			position.y -= (originalSize * growShrinkSpeed) / 2
		elif scale.y > minScale:
			scale.y -= growShrinkSpeed
			position.y += (originalSize * growShrinkSpeed) / 2
	if Input.is_action_pressed("Scale Down"):
		if growMode:
			scale.y += growShrinkSpeed
			position.y += (originalSize * growShrinkSpeed) / 2
		elif scale.y > minScale:
			scale.y -= growShrinkSpeed
			position.y -= (originalSize * growShrinkSpeed) / 2
