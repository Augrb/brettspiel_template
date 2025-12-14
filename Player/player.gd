#region header
extends CharacterBody2D
## doc comment

# signals
# enums
# constants
# static variables
# @export variables
@export var speed = 400
# vars
var target = position
# @onready variables
#endregion

func _ready() -> void:
	target = %Player.global_position


func _input(event: InputEvent) -> void:
	if event.is_action_pressed(&"click"):
		target = get_global_mouse_position()


@warning_ignore("unused_parameter")
func _physics_process(delta: float) -> void:
	velocity = position.direction_to(target) * speed
	if position.distance_to(target) > 10:
		move_and_slide()
