#region header
class_name Player
extends Node2D
## doc comment

# signals
# enums
# constants
# static variables
# @export variables
@export var movement_time: float = 0.3
# vars
var current_tile: BasicTile = null
var previous_tile: BasicTile = null

var zoom_min: float = 0.6
var zoom_max: float = 2.5
var zoom_speed: float = 0.1
# @onready variables
@onready var camera: Camera2D = $Camera2D
#endregion

# 
func _unhandled_input(event: InputEvent) -> void:
	# Checking if the event is a mouse-scroll-event
	if event is InputEventMouseButton and event.is_pressed():
		
		# Mouse button wheel up = zoom in
		if event.button_index == MOUSE_BUTTON_WHEEL_UP:
			camera.zoom += Vector2(zoom_speed, zoom_speed)
		
		# Mouse button wheel down = zoom out
		elif event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
			camera.zoom -= Vector2(zoom_speed, zoom_speed)
		
		# Clamping to min and max boundaries
		camera.zoom.x = clamp(camera.zoom.x, zoom_min, zoom_max)
		camera.zoom.y = clamp(camera.zoom.y, zoom_min, zoom_max)


# Sets the starting position of the player.
func set_start_position(tile: BasicTile) -> void:
	current_tile = tile
	previous_tile = null  # No last tile at the start
	global_position = tile.global_position


# Movement logic for moving one tile.
func move_to_tile(new_tile: BasicTile) -> void:
	previous_tile = current_tile
	current_tile = new_tile
	
	# Visual movement from tile to new tile
	var tween = create_tween()
	tween.tween_property(self, "global_position", new_tile.global_position, movement_time)
	
	await tween.finished
