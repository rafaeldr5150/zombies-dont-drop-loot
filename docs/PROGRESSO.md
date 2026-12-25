# Progresso

## Fase atual
**Fase 1 (uma sala jogável)**: implementada, esperando o OK de quem vai testar.

## Caminho do Godot
No ambiente da nuvem: `/home/user/godot/Godot_v4.7.2-stable_linux.x86_64` (4.7.2.stable.official).
No computador: ainda não informado (não é preciso enquanto a sessão for na nuvem).

## Decisões
- Trabalho na branch `versao-2.5d`, criada a partir de `master` (commit 1907f0d). O código 2D fica.
- Renderizador: GL Compatibility.
- `.gitignore`: `.claude/` e `*.import` passaram a ser guardados (aprovado).
- Cenas novas em `scenes/3d/`, scripts em `scripts/3d/`. Interior da sala: 20 x 12 metros.
- Câmera ortográfica, inclinada 52 graus. Com perspectiva, o personagem aparecia torto nos cantos.
- O sprite é esticado 1,62x na altura para compensar a inclinação da câmera, e não faz sombra.
- Fiscais da Fase 1: sem erros no Godot e nenhum item "NÃO CUMPRIDO" (rodados por agentes comuns lendo os arquivos em `.claude/agents/`).
- Velocidades: as do 2D divididas por 20 (andar 5 m/s, correr 9 m/s).
- Camadas de colisão: jogador 1, zumbis 2 (Fase 2), cenário 4.

## Perguntas em aberto
- "Lucas" ou "Joey" nos textos (antes da Fase 2).
- Quer um indicador de fôlego no HUD? E a munição (não existe tiro)?
- Origem das imagens de `assets/sprites/` (para o CREDITOS.md).

## Avisos conhecidos (vêm do código 2D antigo)
- `assets/sprites/joey.png` é um JPEG com nome de PNG: o Godot dá erro ao importar. O jogo usa a cópia em `assets/sprites/limpos/`.
- `scripts/rooms/RoomManager.gd` (linhas 116 e 127) não carrega no Godot 4.7.2. Será resolvido na Fase 3.

## Renderizador: o que foi conferido
- Terrain3D: a documentação oficial diz que o Compatibility é totalmente suportado desde o Terrain3D 1.0 e o Godot 4.4 (doc/docs/platforms.md).
- Effekseer: não achei declaração oficial sobre o Compatibility. Conferir na prática na Fase 5.
- Voxel Tools: não achei declaração oficial. É um experimento à parte (Fase 7).

## O que existia antes da Fase 1 (código 2D)
Existe: movimento, corrida com fôlego, golpe (esquerda/direita), estados do zumbi, fragmentos de história, gerador de layout 5x5.

Falta ou está quebrado:
- As 4 cenas de sala que o `RoomManager.gd` procura não existem (sem chão nem paredes).
- Nenhum zumbi na cena principal.
- `Player.tscn` e `Zombie.tscn` não têm textura no sprite (ficam invisíveis).
- HUD é texto fixo; nada escuta `stats_changed`.
- Sem tela de morte, sem recomeço; nada escuta `lore_unlocked`.
- HUD mostra munição, mas não há tiro.
- Só há 5 fragmentos; da 6ª morte em diante não aparece nada.
- Confirmado no Godot: `RoomManager.gd` usa `:=` em `var next` e `var n` com valores sem tipo, o que costuma dar erro de leitura do script.

## Imagens
As três são JPEG 1024x1024. O xadrez do "fundo transparente" está pintado na imagem, então precisa ser removido em cópias.
