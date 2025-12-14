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
# @onready variables
#endregion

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
