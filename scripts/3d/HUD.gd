extends CanvasLayer

@export var jogador: Node

@onready var vida: Label = $Vida

func _ready() -> void:
	jogador.stats_changed.connect(_atualizar)
	_atualizar(jogador.stats)

func _atualizar(stats: PlayerStats) -> void:
	vida.text = "HP: %d/%d" % [stats.hp, stats.max_hp]
