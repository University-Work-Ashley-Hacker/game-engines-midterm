class_name EnemyBubbled
extends State

@export var enemy: Enemy

func _ready() -> void:
	enemy.bubbled_state_changed.connect(func(state: bool): if not state: Transitioned.emit(self, "Default"))
	enemy.popped.connect(func(): Transitioned.emit(self, "Dead"))

func Enter() -> void:
	print("Entered Bubbled")

func Exit() -> void:
	pass

func Update(_delta : float) -> void:
	pass

func Physics_Update(_delta : float) -> void:
	if enemy.in_bubble:
		enemy.position = enemy.in_bubble.position
