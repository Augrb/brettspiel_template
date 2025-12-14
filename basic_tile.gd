#region header
class_name BasicTile
extends Area2D
## doc comment

# signals
signal tile_was_chosen(this_tile)
# enums
# constants
# static variables
# @export variables
@export var neighbors: Array[BasicTile] = []
# vars
# @onready variables
#endregion

func _ready() -> void:
	pass


# This function changes the color of the tiles the player can move onto.
func set_as_active(is_active: bool) -> void:
	if is_active:
		%Sprite2D.frame = 2
	else:
		%Sprite2D.frame = 0


# This gets executed when the tile is clicked and emits the signal, that it was clicked.
@warning_ignore("unused_parameter")
func _on_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		tile_was_chosen.emit(self)
