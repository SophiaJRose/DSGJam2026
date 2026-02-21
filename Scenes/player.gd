extends CharacterBody2D

var baseSpeed = 0.05
var scalingLeft = false
var scalingRight = false
var scalingUp = false
var scalingDown = false

const originalSize = 32
const minScale = 0.5

# Called when the node enters the scene tree for the first time.
func _ready():
	motion_mode = CharacterBody2D.MOTION_MODE_FLOATING

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta):
	var squished_vert = $UpShapeCast2D.is_colliding() and $DownShapeCast2D.is_colliding()
	var squished_hori = $LeftShapeCast2D.is_colliding() and $RightShapeCast2D.is_colliding()
	var growShrinkSpeed = baseSpeed
	if Input.is_action_pressed("Faster"):
		growShrinkSpeed = baseSpeed * 2
	## Expand in direction when pressing button
	## Don't allow expansion in two opposite directions at once
	if Input.is_action_pressed("Scale Left") and not scalingRight:
		if not squished_hori:
			scale.x += growShrinkSpeed
			position.x -= (originalSize * growShrinkSpeed) / 2
			scalingLeft = true
	if Input.is_action_pressed("Scale Right") and not scalingLeft:
		if not squished_hori:
			scale.x += growShrinkSpeed
			position.x += (originalSize * growShrinkSpeed) / 2
			scalingRight = true
	if Input.is_action_pressed("Scale Up") and not scalingDown:
		if not squished_vert:
			scale.y += growShrinkSpeed
			position.y -= (originalSize * growShrinkSpeed) / 2
			scalingUp = true
	if Input.is_action_pressed("Scale Down") and not scalingUp:
		if not squished_vert:
			scale.y += growShrinkSpeed
			position.y += (originalSize * growShrinkSpeed) / 2
			scalingDown = true
	## Snap back on releasing button
	if Input.is_action_just_released("Scale Left") and scalingLeft:
		var rightEdge = position.x + (originalSize * scale.x / 2)
		scale.x = 1
		position.x = rightEdge - (originalSize / 2)
		scalingLeft = false
	if Input.is_action_just_released("Scale Right") and scalingRight:
		var leftEdge = position.x - (originalSize * scale.x / 2)
		scale.x = 1
		position.x = leftEdge + (originalSize / 2)
		scalingRight = false
	if Input.is_action_just_released("Scale Up") and scalingUp:
		var bottomEdge = position.y + (originalSize * scale.y / 2)
		scale.y = 1
		position.y = bottomEdge - (originalSize / 2)
		scalingUp = false
	if Input.is_action_just_released("Scale Down") and scalingDown:
		var topEdge = position.y - (originalSize * scale.y / 2)
		scale.y = 1
		position.y = topEdge + (originalSize / 2)
		scalingDown = false
	move_and_slide()
