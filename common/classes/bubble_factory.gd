class_name BubbleFactory
extends Node2D

var green_color: Color = "#02ff00"
var blue_color: Color = "#22b5ff"
@export var bubble_pool: ObjectPool2D

var bubble_parent: Node2D:
	get:
		if bubble_parent == null:
			bubble_parent = get_tree().get_first_node_in_group("bubble_parent")
		return bubble_parent
	set(value):
		bubble_parent = value

func _ready() -> void:
	SignalBus.bubble_popped.connect(func(bubble: Bubble): bubble_pool.return_to_pool(bubble))

func create_bubble(player: PlayerID, dir: float = 1, spawn_at: Vector2 = Vector2.ZERO,) -> Bubble:
	var instance: Bubble = bubble_pool.retrieve_from_pool()
	instance.dir = dir
	instance.color = player.color
	instance.color.a = .25
	bubble_parent.add_child(instance)
	instance.position = spawn_at
	instance.player = player
	return instance
	
