extends CharacterBody3D

# As velocidades de PlayerStats estão em pixels (jogo 2D). No 3D usamos metros.
const PIXELS_POR_METRO := 20.0

const ALCANCE_GOLPE := 2.2
const ABERTURA_GOLPE := 60.0  # graus para cada lado

var stats := PlayerStats.new()
var morto := false

var _correndo := false
var _espera_folego := 0.0

@onready var sprite: Sprite3D = $Sprite3D

signal stats_changed(stats: PlayerStats)
signal died

func _ready() -> void:
	add_to_group("player")

func _physics_process(delta: float) -> void:
	_atualizar_folego(delta)
	_mover()

func _unhandled_input(event: InputEvent) -> void:
	if not morto and event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		_golpear_para(event.position)

# ─── Combate ───────────────────────────────────────────────────────────
# Golpe na direção do clique
func _golpear_para(ponto_na_tela: Vector2) -> void:
	var camera := get_viewport().get_camera_3d()
	# Plano na altura do peito, para o clique em cima do zumbi acertar
	var alvo = Plane(Vector3.UP, 0.9).intersects_ray(
		camera.project_ray_origin(ponto_na_tela), camera.project_ray_normal(ponto_na_tela))
	if alvo == null:
		return
	var mira: Vector3 = alvo - global_position
	mira.y = 0.0
	if mira.x != 0.0:
		sprite.flip_h = mira.x < 0.0
	for zumbi: Node3D in get_tree().get_nodes_in_group("enemy"):
		var ate: Vector3 = zumbi.global_position - global_position
		ate.y = 0.0
		if ate.length() <= ALCANCE_GOLPE and rad_to_deg(mira.angle_to(ate)) <= ABERTURA_GOLPE and caminho_livre(zumbi):
			zumbi.take_damage(stats.melee_damage)

# Não se acerta ninguém através de parede ou caixa (camada 4)
func caminho_livre(alvo: Node3D) -> bool:
	var altura := Vector3(0, 0.5, 0)
	var raio := PhysicsRayQueryParameters3D.create(global_position + altura, alvo.global_position + altura, 4)
	return get_world_3d().direct_space_state.intersect_ray(raio).is_empty()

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
	if morto:
		return
	stats.hp = max(0, stats.hp - amount)
	stats_changed.emit(stats)
	sprite.modulate = Color(1, 0.3, 0.3)
	create_tween().tween_property(sprite, "modulate", Color.WHITE, 0.2)
	if stats.hp <= 0:
		_morrer()

func _morrer() -> void:
	morto = true
	set_physics_process(false)
	$CollisionShape3D.set_deferred("disabled", true)
	GameState.on_player_death()  # libera o próximo fragmento da história
	died.emit()
