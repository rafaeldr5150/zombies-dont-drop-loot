extends CharacterBody3D

# As velocidades de PlayerStats estão em pixels (jogo 2D). No 3D usamos metros.
const PIXELS_POR_METRO := 20.0

var stats := PlayerStats.new()

var _correndo := false
var _espera_folego := 0.0

@onready var sprite: Sprite3D = $Sprite3D

signal stats_changed(stats: PlayerStats)

func _ready() -> void:
	add_to_group("player")

func _physics_process(delta: float) -> void:
	_atualizar_folego(delta)
	_mover()

# Movimento só no chão (plano XZ)
func _mover() -> void:
	var dir := Vector3.ZERO
	if Input.is_key_pressed(KEY_LEFT)  or Input.is_key_pressed(KEY_A): dir.x -= 1
	if Input.is_key_pressed(KEY_RIGHT) or Input.is_key_pressed(KEY_D): dir.x += 1
	if Input.is_key_pressed(KEY_UP)    or Input.is_key_pressed(KEY_W): dir.z -= 1
	if Input.is_key_pressed(KEY_DOWN)  or Input.is_key_pressed(KEY_S): dir.z += 1
	dir = dir.normalized()

	_correndo = dir != Vector3.ZERO and Input.is_key_pressed(KEY_SHIFT) and stats.sprint_stamina > 0.0
	var velocidade := stats.sprint_speed if _correndo else stats.walk_speed
	velocity = dir * velocidade / PIXELS_POR_METRO

	if dir.x != 0:
		sprite.flip_h = dir.x < 0

	move_and_slide()

func _atualizar_folego(delta: float) -> void:
	if _correndo:
		stats.sprint_stamina = max(0.0, stats.sprint_stamina - delta)
		_espera_folego = 1.0
	elif _espera_folego > 0.0:
		_espera_folego -= delta
	else:
		stats.sprint_stamina = min(stats.sprint_stamina_max, stats.sprint_stamina + delta * 0.8)

func take_damage(amount: int) -> void:
	stats.hp = max(0, stats.hp - amount)
	stats_changed.emit(stats)
