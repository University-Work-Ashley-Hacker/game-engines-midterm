class_name PlayerInactive
extends State

@export var player: Player


func Enter() -> void:
	player.hide()
	player.player_id.registered_sucessfully.connect(_on_register)

func _on_register() -> void:
	await get_tree().process_frame
	Transitioned.emit(self, "Default")
	player.show()

func Exit() -> void:
	pass

func Update(_delta : float) -> void:
	pass

func Physics_Update(_delta : float) -> void:
	pass
