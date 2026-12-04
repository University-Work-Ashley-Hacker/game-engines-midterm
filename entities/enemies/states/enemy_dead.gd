class_name EnemyDead
extends State

@export var enemy: Enemy
@export var move_component: MoveComponent2D

func Enter() -> void:
	print("Entered Dewad")
	move_component.velocity = Vector2.ZERO
	enemy.global_position = GameManager.get_random_floor_space()
	await get_tree().create_timer(1).timeout
	GameManager.create_random_pickup(enemy.global_position)
	enemy.queue_free()

func Exit() -> void:
	pass

func Update(_delta : float) -> void:
	pass

func Physics_Update(_delta : float) -> void:
	pass
