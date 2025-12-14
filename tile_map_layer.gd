#region header
extends TileMapLayer
## doc comment

# signals
# enums
# constants
const IS_SOLID: String = "is_solid"
const PATH_TAKEN_ATLAS_COORDS: Vector2i = Vector2i(2, 0)  # Coordinates of the used tile for showing the taken path as seen if hovered above the tile in the atlas image
# static variables
# @export variables
# vars
var astargrid: AStarGrid2D = AStarGrid2D.new()
# @onready variables
#endregion

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	setup_grid(18, 10)
	show_path(Vector2i(0, 0), Vector2i(8, 7))


# Erstellt das Gitter für die Wegfindung und bereitet es vor.
# Dafür werden Parameter für die Anzahl der Felder in der Breite
# und in der Höhe entgegengenommen.
# Die Größe der einzelnen Zellen ist auf 64x64 festgelegt.
func setup_grid(width: int, height: int) -> void:
	# Creates the grid for the astar-algorithm
	astargrid.region = Rect2i(0, 0, width, height)
	astargrid.cell_size = Vector2i(64, 64)
	
	# Sets the mode, how a path is calculated (MANHATTAN gives diagonal movement lower scores
	astargrid.default_compute_heuristic = AStarGrid2D.HEURISTIC_MANHATTAN
	
	# Sets calculation mode to not consider moving diagonally
	astargrid.diagonal_mode =AStarGrid2D.DIAGONAL_MODE_NEVER
	
	astargrid.update()
	
	# Checks each cell and whether it is solid or not
	for cell in get_used_cells():
		astargrid.set_point_solid(cell, is_spot_solid(cell))


#
func show_path(start_coords: Vector2i, target_coords: Vector2i) -> void:
	var path_taken = astargrid.get_id_path(start_coords, target_coords)
	for cell in path_taken:
		set_cell(cell, 0, PATH_TAKEN_ATLAS_COORDS)


#
func is_spot_solid(spot_to_check: Vector2i) -> bool:
	return get_cell_tile_data(spot_to_check).get_custom_data(IS_SOLID)
