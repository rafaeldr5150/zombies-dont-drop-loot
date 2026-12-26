extends CanvasLayer

@export var jogador: Node

@onready var fragmento: Label = $Fundo/Caixa/Fragmento
@onready var botao: Button = $Fundo/Caixa/Recomecar

func _ready() -> void:
	hide()
	GameState.lore_unlocked.connect(_mostrar_fragmento)
	jogador.died.connect(_abrir)
	botao.pressed.connect(_recomecar)

func _mostrar_fragmento(texto: String) -> void:
	fragmento.text = texto

func _abrir() -> void:
	show()
	botao.grab_focus()

func _recomecar() -> void:
	get_tree().reload_current_scene()
