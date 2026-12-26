extends CharacterBody3D

enum Estado { PARADO, PERSEGUINDO, ATACANDO }

# Valores do jogo 2D convertidos para metros (pixels / 20)
@export var max_hp := 50
@export var velocidade := 2.5
@export var dano := 12
@export var alcance_ataque := 1.4
@export var alcance_visao := 10.0
@export var intervalo_ataque := 1.5

var hp := 0
var estado := Estado.PARADO
var jogador: Node3D = null

var _espera_ataque := 0.0

@onready var sprite: Sprite3D = $Sprite3D
@onready var agente: NavigationAgent3D = $NavigationAgent3D

func _ready() -> void:
	add_to_group("enemy")
	hp = max_hp
	jogador = get_tree().get_first_node_in_group("player")

func _physics_process(delta: float) -> void:
	_espera_ataque = max(0.0, _espera_ataque - delta)
	velocity = Vector3.ZERO
	if jogador == null or jogador.morto:
		estado = Estado.PARADO
		return

	var distancia := global_position.distance_to(jogador.global_position)
	match estado:
		Estado.PARADO:
			if distancia <= alcance_visao:
				estado = Estado.PERSEGUINDO
		Estado.PERSEGUINDO:
			if distancia <= alcance_ataque and jogador.caminho_livre(self):
				estado = Estado.ATACANDO
			else:
				_perseguir()
		Estado.ATACANDO:
			if distancia > alcance_ataque * 1.5 or not jogador.caminho_livre(self):
				estado = Estado.PERSEGUINDO
			elif _espera_ataque <= 0.0:
				jogador.take_damage(dano)
				_espera_ataque = intervalo_ataque

func _perseguir() -> void:
	# O mapa de navegação só fica pronto depois do primeiro quadro de física
	if NavigationServer3D.map_get_iteration_id(agente.get_navigation_map()) == 0:
		return
	agente.target_position = jogador.global_position
	var dir := agente.get_next_path_position() - global_position
	dir.y = 0.0
	velocity = dir.normalized() * velocidade
	if dir.x != 0.0:
		sprite.flip_h = dir.x < 0.0
	move_and_slide()

func take_damage(amount: int) -> void:
	if hp <= 0:
		return
	hp -= amount
	estado = Estado.PERSEGUINDO
	_piscar()
	if hp <= 0:
		# Zumbis não deixam item nenhum: é a ideia central do jogo.
		queue_free()

func _piscar() -> void:
	sprite.modulate = Color(4, 4, 4)
	create_tween().tween_property(sprite, "modulate", Color.WHITE, 0.2)
