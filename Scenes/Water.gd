extends TileMapLayer

const water_terrain = 1
@onready var player = get_node("/root/Level3/Player")
@onready var playerOrigPos = player.position
@onready var splash = get_node("/root/Level3/Splash")
var splashTimer = -1
	
func _process(delta):
	if splashTimer > 0:
		splashTimer -= 1
	if splashTimer == 0:
		splash.visible = false
		player.position = playerOrigPos
		player.visible = true
		splashTimer = -1

func _on_player_snapped_to_place(position):
	var coords = Vector2(floor(position.x / 32), floor(position.y / 32))
	var tile_data = get_cell_tile_data(coords)
	if tile_data.terrain == water_terrain:
		player.visible = false
		splash.position = player.position
		splash.visible = true
		splashTimer = 45
		
