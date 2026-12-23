
extends Node

var player_spawn_position: Vector2 = Vector2.ZERO
var has_spawn_position: bool = false


func set_player_spawn(position: Vector2) -> void:
	player_spawn_position = position
	has_spawn_position = true
