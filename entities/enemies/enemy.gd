class_name Enemy
extends CharacterBody2D

signal bubbled_state_changed(state: bool)
signal popped

var bubbled: bool = false
var in_bubble: Bubble
var dead: bool = false
@export var hitbox: HitboxComponent2D
@export var hurtbox: HurtboxComponent2D
@export var col: CollisionShape2D
@export var move_component: MoveComponent2D

@export var bubble_timer: Timer

func _ready() -> void:
	bubble_timer.timeout.connect(_on_bubble_timer_timeout)


func bubble(bub: Bubble) -> void:
	bubble_timer.start()
	bubbled = true
	in_bubble = bub
	hitbox.active = false
	hurtbox.set_deferred("active", true)
	col.set_deferred("disabled", true)
	bubbled_state_changed.emit(true)

func unbubble() -> void:
	print("Unbubble")
	bubbled = false
	if in_bubble: in_bubble.queue_free()
	in_bubble = null
	hurtbox.active = false
	hitbox.set_deferred("active", true)
	col.set_deferred("disabled", false)
	bubbled_state_changed.emit(false)

func pop() -> void:
	popped.emit()
	bubble_timer.stop()
	if in_bubble: in_bubble.player.score += 50
	
	dead = true
	in_bubble = null
	bubbled = false

func _on_bubble_timer_timeout() -> void:
	unbubble()
