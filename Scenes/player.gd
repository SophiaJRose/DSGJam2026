extends CharacterBody2D

var growMode: bool = true
var baseSpeed = 0.05

const originalSize = 32
const minScale = 0.5

# Called when the node enters the scene tree for the first time.
func _ready():
	motion_mode = CharacterBody2D.MOTION_MODE_FLOATING

func _unhandled_input(event):
	if event.is_action_pressed("Switch"):
		growMode = !growMode

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta):
	var squished_vert = $UpShapeCast2D.is_colliding() and $DownShapeCast2D.is_colliding()
	var squished_hori = $LeftShapeCast2D.is_colliding() and $RightShapeCast2D.is_colliding()
	var growShrinkSpeed = baseSpeed
	if Input.is_action_pressed("Faster"):
		growShrinkSpeed = baseSpeed * 2
	if Input.is_action_pressed("Scale Left"):
		if growMode and not squished_hori:
			scale.x += growShrinkSpeed
			position.x -= (originalSize * growShrinkSpeed) / 2
		elif not growMode and scale.x > minScale:
			scale.x -= growShrinkSpeed
			position.x += (originalSize * growShrinkSpeed) / 2
	if Input.is_action_pressed("Scale Right"):
		if growMode and not squished_hori:
			scale.x += growShrinkSpeed
			position.x += (originalSize * growShrinkSpeed) / 2
		elif not growMode and scale.x > minScale:
			scale.x -= growShrinkSpeed
			position.x -= (originalSize * growShrinkSpeed) / 2
	if Input.is_action_pressed("Scale Up"):
		if growMode and not squished_vert:
			scale.y += growShrinkSpeed
			position.y -= (originalSize * growShrinkSpeed) / 2
		elif not growMode and scale.y > minScale:
			scale.y -= growShrinkSpeed
			position.y += (originalSize * growShrinkSpeed) / 2
	if Input.is_action_pressed("Scale Down"):
		if growMode and not squished_vert:
			scale.y += growShrinkSpeed
			position.y += (originalSize * growShrinkSpeed) / 2
		elif not growMode and scale.y > minScale:
			scale.y -= growShrinkSpeed
			position.y -= (originalSize * growShrinkSpeed) / 2
	move_and_slide()
