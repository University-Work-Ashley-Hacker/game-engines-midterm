class_name Player
extends CharacterBody2D

@export var player_id: PlayerID
@export var respawn_point: Marker2D
@export var bubble_factory: BubbleFactory

func respawn_player() -> void:
	global_position = GameManager.get_spawn(player_id.id).global_position
