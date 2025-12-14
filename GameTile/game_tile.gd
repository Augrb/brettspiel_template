#region header
class_name GameTile
extends Area2D
## Einzelnes, allgemeines Aktionsfeld.

# signals
# enums
# constants
const GAMETILE_TEXTURE = preload("uid://xrvg6j13ywut")
# static variables
# @export variables
@export var tile_type_texture: Texture2D
@export var neighbors: Array[GameTile] = []
# vars
# @onready variables
#endregion


## Virtuelle Funktion, die von erbenden Klassen überschrieben werden muss.
func activate_tile_effect() -> void:
	pass


## Wechselt die Texture vom Sprite2D zu dem passenden Texture des aufgedeckten Feldtyps.
func reveal_tile_type() -> void:
	%Sprite2D.texture = tile_type_texture


## Wechselt die Texture vom Sprite2D des aufgedeckten Feldtyps zur Gametile Texture.
func hide_tile_type() -> void:
	%Sprite2D.texture = GAMETILE_TEXTURE


## Wenn der Spieler auf das Feld tritt, wird die Funktion zum Aufdecken des Feldtyps aufgerufen.
func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		reveal_tile_type()


## Wenn der Spielder das Feld verlässt, wird die Funktion zum Verstecken des Feldtyps aufgerufen.
func _on_body_exited(body: Node2D) -> void:
	if body.is_in_group("player"):
		hide_tile_type()
