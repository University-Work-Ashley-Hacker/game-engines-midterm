class_name PlayerDead
extends State

@export var move_component: MoveComponent2D
@export var player: Player
@export var sprite: Sprite2D

func Enter() -> void:
	_rotate_sprite_dead()
	move_component.velocity = Vector2.ZERO
	await get_tree().create_timer(1).timeout
	if player.player_id.lives > 0:
		player.player_id.lives -= 1
		player.respawn_player()
		Transitioned.emit(self, "Default")
	else:
		queue_free()

func Exit() -> void:
	sprite.rotation_degrees = 0

func Update(_delta : float) -> void:
	pass

func Physics_Update(_delta : float) -> void:
	pass

func _rotate_sprite_dead() -> void:
	if sprite.flip_h:
		sprite.rotation_degrees = 90
	else:
		sprite.rotation_degrees = -90
