# Progresso

## Fase atual
"Antes de mexer" feito. **Fase 1 ainda não começou**: esperando as respostas abaixo.

## Caminho do Godot
Ainda não definido. A sessão atual roda na nuvem (Linux) e não tem Godot instalado.

## Decisões
- Trabalho na branch `versao-2.5d`, criada a partir de `master` (commit 1907f0d). O código 2D fica.

## Perguntas em aberto
1. Renderizador (recomendado: manter GL Compatibility).
2. Posso baixar o Godot 4.7.2 (godotengine/godot-builds, licença MIT) no ambiente da nuvem, para testar?
3. `.gitignore`: tirar `.claude/` e `*.import`? (sem isso, os fiscais não vão para o repositório)
4. "Lucas" ou "Joey" nos textos (pode ficar para a Fase 2).

## Renderizador: o que foi conferido
- Terrain3D: a documentação oficial diz que o Compatibility é totalmente suportado desde o Terrain3D 1.0 e o Godot 4.4 (doc/docs/platforms.md).
- Effekseer: não achei declaração oficial sobre o Compatibility. Conferir na prática na Fase 5.
- Voxel Tools: não achei declaração oficial. É um experimento à parte (Fase 7).

## O que existe e o que está quebrado (código 2D)
Existe: movimento, corrida com fôlego, golpe (esquerda/direita), estados do zumbi, fragmentos de história, gerador de layout 5x5.

Falta ou está quebrado:
- As 4 cenas de sala que o `RoomManager.gd` procura não existem (sem chão nem paredes).
- Nenhum zumbi na cena principal.
- `Player.tscn` e `Zombie.tscn` não têm textura no sprite (ficam invisíveis).
- HUD é texto fixo; nada escuta `stats_changed`.
- Sem tela de morte, sem recomeço; nada escuta `lore_unlocked`.
- HUD mostra munição, mas não há tiro.
- Só há 5 fragmentos; da 6ª morte em diante não aparece nada.
- Suspeita (confirmar rodando o Godot): `RoomManager.gd` usa `:=` em `var next` e `var n` com valores sem tipo, o que costuma dar erro de leitura do script.

## Imagens
As três são JPEG 1024x1024. O xadrez do "fundo transparente" está pintado na imagem, então precisa ser removido em cópias.
