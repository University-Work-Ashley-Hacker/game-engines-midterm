class_name EnemyDefault
extends State

@export var enemy: Enemy
var _move_speed: int = 20
@export var _move_component: MoveComponent2D
@export var _stat_component: StatComponent
@export var _sprite: Sprite2D
@export var _move_timer: Timer

var was_on_ground: bool = false
var _move_dir: int = 0

func _ready() -> void:
	_move_speed = _stat_component.stats.move_speed
	_move_timer.timeout.connect(_move_timout)
	enemy.bubbled_state_changed.connect(func(state: bool): if state: Transitioned.emit(self, "Bubbled"))

func Enter() -> void:
	_move_timout()

func Exit() -> void:
	pass

func Update(_delta : float) -> void:
	pass

func Physics_Update(delta : float) -> void:
	var grav := enemy.get_gravity()
	if not enemy.is_on_floor():
		_move_dir = 0
		if _move_component.velocity.y > 0.1: grav *= 2
		_move_component.velocity += grav * delta
	
	if _move_dir == 1 or _move_dir == -1:		
		_sprite.flip_h = _move_dir == 1
	
	if not was_on_ground and enemy.is_on_floor():
		_land()
	
	
	if _move_dir:
		_move_component.velocity.x = _move_dir * _move_speed
	else:
		_move_component.velocity.x = move_toward(enemy.velocity.x, 0, _move_speed)
	
	was_on_ground = enemy.is_on_floor()

func _land() -> void:
	_pick_random_dir()

func _get_random_move_time() -> float:
	return randf_range(0.0, 1.0)

func _pick_random_dir() -> void:
	_move_dir = [-1, 1].pick_random()

func _move_timout() -> void:
	_pick_random_dir()
	_move_timer.start(_get_random_move_time())
