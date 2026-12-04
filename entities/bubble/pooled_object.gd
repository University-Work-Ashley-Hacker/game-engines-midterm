class_name PooledObject2D
extends Node2D

@warning_ignore("unused_signal")
signal before_retrieved_from_pool
@warning_ignore("unused_signal")
signal retrieved_from_pool
@warning_ignore("unused_signal")
signal returned_to_pool

var pool: ObjectPool2D

func _ready() -> void:
	unique_name_in_owner = true
