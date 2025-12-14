#region header
extends Node2D
## doc comment

# signals
# enums
# constants
# static variables
# @export variables
# vars
var steps_left: int = 0
var is_moving: bool = false
var possible_targets: Dictionary = {}
# @onready variables
@onready var player: Player = $Player
@onready var board: Node2D = $Board
@onready var button: TextureButton = $CanvasLayer/Button
@onready var background: Sprite2D = $Background
#endregion

func _ready() -> void:
	# 1. Combining all tiles with the logic
	for child in board.get_children():
		if child is BasicTile:
			child.tile_was_chosen.connect(_on_tile_was_clicked)
	
	# 2. Set player on starting tile (first child of board for testing)
	var starting_tile = board.get_child(0)
	player.set_start_position(starting_tile)
	
	# 3. Set camera boundaries
	setup_camera_boundaries()


# 
func setup_camera_boundaries() -> void:
	# Assign a variable to the player camera
	var camera = player.get_node("Camera2D")
	
	# Get background dimensions and assign them to a variable
	var rect = background.get_rect()
	var pos = background.global_position
	var bg_scale = background.scale
	
	# Calculate boundaries for the camera: Position + (local_boundary * scale)
	camera.limit_left = pos.x + (rect.position.x * bg_scale.x)
	camera.limit_right = pos.x + (rect.end.x * bg_scale.x)
	camera.limit_top = pos.y + (rect.position.y * bg_scale.y)
	camera.limit_bottom = pos.y + (rect.end.y * bg_scale.y)


#
func _on_button_pressed() -> void:
	# Deactivate the button
	button.visible = false
	
	# Random number between 1-6
	steps_left = randi() % 6 + 1
	print("Gewürfelt: ", steps_left)
	
	# Reset
	possible_targets.clear()
	
	# Remove old highlighted targets
	for child in board.get_children():
		if child is BasicTile:
			child.set_as_active(false)
	
	search_for_targets(player.current_tile, null, steps_left, [])
	
	# Checking if there are actually any targets
	if possible_targets.is_empty():
		print("Keine Züge möglich!")
		button.visible = true
		return
	
	is_moving = true


# 
func search_for_targets(current_tile: BasicTile, previous_tile: BasicTile, steps: int, previous_path: Array) -> void:
	# 1. Return if no steps left
	if steps <= 0:
		current_tile.set_as_active(true)
		possible_targets[current_tile] = previous_path
		return
	
	# 2. If steps are left keep searching
	for neighbor in current_tile.neighbors:
		if neighbor != previous_tile:
			# Copy path and add neighbor
			var new_path = previous_path.duplicate()
			new_path.append(neighbor)
			
			# Call itself again to search recursively until no steps are left
			search_for_targets(neighbor, current_tile, steps - 1, new_path)


# 
func _on_tile_was_clicked(clicked_tile: BasicTile) -> void:
	if not is_moving: return
	
	# Checking if the clicked tile is a valid target
	if possible_targets.has(clicked_tile):
		var path = possible_targets[clicked_tile]
		move_player_along_the_path(path)
	else:
		print("Dieses Feld ist mit ", steps_left, " Schritten nicht erreichbar!")


#
func move_player_along_the_path(path: Array) -> void:
	is_moving = false
	
	# Removing all highlights
	for child in board.get_children():
		if child is BasicTile:
			child.set_as_active(false)
	
	# Follow the path step by step
	for step in path:
		await player.move_to_tile(step)
	
	print("Zug beendet.")
	
	button.visible = true
