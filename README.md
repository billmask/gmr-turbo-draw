# GMR Turbo Draw

Aplicação desktop de desenho e animação 2D feita no Godot. O objetivo é desenhar à mão livre com mouse ou mesa digitalizadora, trabalhar com camadas e criar animações quadro a quadro.

A referência Wacom representa a experiência de entrada com caneta e pressão em uma mesa conectada ao computador. O aplicativo não substitui o hardware ou seus drivers. A compatibilidade deverá ser comprovada em dispositivos reais.

## Estado atual

Base Godot da M1 e desenho da M2 implementados: interface, documento, navegação, pincel, borracha, pressão e histórico. O Backlog.md registra tarefas, critérios de aceite, dependências e evidências. Não há prazo ou plataforma final de distribuição definidos.

## Milestones

| Milestone | Resultado esperado | Tarefas |
| --- | --- | --- |
| M1 — Projeto básico da aplicação | Base executável, interface de editor, documento vazio e navegação | DRAW-1 a DRAW-6 |
| M2 — Desenho e mesa digitalizadora | Pincel, borracha, cores, pressão da caneta e desfazer/refazer | DRAW-7 a DRAW-9 |
| M3 — Camadas e arquivos | Composição em camadas, projetos editáveis e importação/exportação PNG | DRAW-10 a DRAW-12 |
| M4 — Animação 2D | Timeline, quadros, onion skin, reprodução e sequência PNG | DRAW-13 a DRAW-15 |
| M5 — Distribuição e usabilidade | Medições de desempenho e pacote desktop validado | DRAW-16 a DRAW-17 |

As milestones posteriores à M1 são uma decomposição inicial do objetivo e podem ser refinadas antes da execução. Animação significa inicialmente quadro a quadro; rigging, áudio e exportação de vídeo não estão incluídos neste planejamento.

## Primeira milestone: projeto básico da aplicação

1. **DRAW-1 — Inicializar a aplicação Godot:** definir a versão, criar o projeto e documentar execução; concluir com abertura no editor e inicialização sem erros.
2. **DRAW-2 — Criar a interface principal do editor:** menus, ferramentas, painéis e área central; conferir redimensionamento e identificar ações futuras.
3. **DRAW-3 — Criar um documento de desenho vazio:** definir dimensões, mostrar página e transparência e recusar dimensões inválidas.
4. **DRAW-4 — Navegar pela área de desenho:** zoom, pan, ajuste à janela e visualização a 100%, sem modificar o conteúdo.
5. **DRAW-5 — Definir os limites dos componentes da aplicação:** documentar responsabilidades de interface, documento, ferramentas, histórico e futura animação.
6. **DRAW-6 — Validar a primeira milestone de ponta a ponta:** reproduzir o fluxo em checkout limpo e registrar evidências e limitações.

A M1 termina com uma base navegável pronta para receber as ferramentas. O desenho utilizável é a entrega da M2. Começar por DRAW-1; DRAW-6 depende da navegação e da definição dos componentes.

## Consultar e manter as tarefas

Requer Node.js e npm para a ferramenta de planejamento. O aplicativo será Godot; Node.js serve ao Backlog.md.

```sh
npm install
./bin/backlog task list --plain
./bin/backlog task 1 --plain
./bin/backlog board
./bin/backlog milestone list
```

Para abrir a interface web local:

```sh
./bin/backlog.sh
```

O comando instala as dependências automaticamente se o executável local do Backlog.md estiver ausente. É necessário ter Node.js e npm disponíveis e acesso à internet na primeira instalação. Quando há `package-lock.json`, a instalação usa `npm ci`; caso contrário, usa `npm install`.

Os registros versionáveis ficam em [backlog/tasks](backlog/tasks) e as milestones em [backlog/milestones](backlog/milestones). Use a CLI ou a interface web para alterar tarefas e preservar metadados. O lançador `bin/backlog` sempre opera na raiz deste repositório.

Antes de implementar, mover a tarefa para **In Progress** e registrar o plano. Marcar **Done** somente após verificar seus critérios e registrar os resultados. Testes headless não comprovam aparência, latência percebida ou compatibilidade física da mesa: essas verificações devem ser registradas separadamente.

O Backlog.md está configurado para operar nos arquivos do projeto, sem commits automáticos ou operações remotas.

## Executar a aplicação Godot

Versão de referência: **Godot 4.7.2 stable**, GDScript e renderizador Compatibility. Instale o Godot e deixe `godot` no PATH, ou defina `GODOT_BIN=/caminho/para/godot`.

```sh
./bin/draw.sh --editor
./bin/draw.sh
./bin/draw.sh --headless --editor --import
./bin/draw.sh --headless --quit-after 3
```

Estrutura: `scenes/` contém a cena de entrada; `scripts/ui/` contém a interface; `scripts/model/` contém o estado do documento; `assets/` é reservado aos recursos gráficos; `tests/` contém verificações executáveis; `docs/validation/` guarda evidências. A pasta `.godot/` é gerada localmente e ignorada pelo Git.

### Usar a base do editor

Janela inicial de 1280 × 800, com mínimo de **960 × 640**. Abra **Novo documento** ou use **Ctrl+N**, informe largura e altura inteiras de **1 a 8192 pixels** e confirme com **Criar documento**. Tab move o foco entre campos e botões; Enter no campo de altura cria o documento; Esc cancela. Valores inválidos mantêm o diálogo aberto e mostram uma mensagem. Criar outra página substitui o documento atual e descarta seu desenho em memória.

O quadriculado representa a transparência e o fundo escuro representa o espaço externo à página. Os controles disponíveis são:

| Controle | Resultado |
| --- | --- |
| Roda do mouse sobre a tela | Zoom ancorado no cursor, entre 5% e 1600% |
| Botão do meio + arrastar | Mover visualização |
| Espaço + botão esquerdo + arrastar | Mover visualização |
| F ou botão Ajustar | Enquadrar a página; acompanha redimensionamento |
| 1 ou botão 100% | Um pixel do documento por pixel da visualização |
| Arquivo → Sair | Encerrar a aplicação |

Os atalhos de navegação não atuam durante o diálogo. Navegação não altera o documento. Pincel, borracha e cores estão descritos na seção M2; salvamento e camadas chegam na M3 e animação na M4.

### Verificar a M1

```sh
./bin/test.sh
./bin/test.sh --visual
```

O primeiro comando executa testes headless, sem exigir servidor gráfico. O segundo exige uma sessão gráfica e percorre o fluxo com eventos de teclado e mouse, incluindo redimensionamento; salva capturas em `docs/validation/`. Os testes isolam dados e configurações em uma pasta temporária e a removem ao terminar. `GODOT_BIN` também pode selecionar o executável nesses comandos.

Consulte [arquitetura](docs/architecture.md) e [evidências de validação](docs/validation/M1.md). As capturas permitem conferir aparência; testes automatizados não comprovam compatibilidade com mesa digitalizadora nem latência percebida.

## Desenhar com mouse ou mesa digitalizadora (M2)

Crie um documento e use o botão esquerdo ou encoste a ponta da caneta sobre a página. Um clique sem movimento faz um ponto. Os traços são contínuos entre amostras e ficam recortados à página.

- **B / Pincel** e **E / Borracha** escolhem a ferramenta. A borracha remove transparência; não pinta de branco.
- **Cor** abre o seletor. O alfa da cor é multiplicado pela opacidade escolhida.
- **Tamanho** vai de 1 a 128 pixels do documento e independe do zoom.
- **Opacidade** vai de 0 a 100%. Dentro de um mesmo traço, a cobertura usa o maior valor aplicado em cada pixel; sobrepor outro traço acumula tinta.
- **Pressão** pode estar desligada, controlar tamanho ou controlar opacidade. O padrão é tamanho. Eventos sem pressão utilizam força completa para manter o mouse utilizável.
- **Ctrl+Z** desfaz, **Ctrl+Y** ou **Ctrl+Shift+Z** refaz. Os botões do painel têm o mesmo efeito. Um gesto completo ocupa uma operação; uma edição nova após desfazer descarta o futuro.
- O histórico conserva até **50 operações** e **64 MiB** de blocos de imagem, incluindo o futuro disponível para refazer. As operações mais antigas são descartadas primeiro. Um traço maior que o orçamento permanece desenhado, mas não pode ser desfeito.
- Botão direito mantido ao iniciar um traço funciona como borracha temporária. O botão lateral precisa estar mapeado para direito pelo sistema; se estiver mapeado para botão do meio, aciona navegação. Ponta invertida usa borracha quando o sistema informa esse recurso. Inclinação aparece no diagnóstico, mas o pincel redondo não muda de formato com ela.

O indicador de pressão mostra o valor recebido pelo Godot, antes do fallback do mouse. Soltar o botão ou perder o foco encerra o traço. Os atalhos de ferramenta e histórico não alteram o documento enquanto campos de texto estão sendo editados. Os controles de navegação da M1 continuam disponíveis.

**Os desenhos ainda existem somente na memória da sessão.** Salvar, reabrir e exportar pertencem à M3. Criar outro documento ou encerrar a aplicação descarta o conteúdo atual.

### Diagnosticar uma caneta real

```sh
TURBO_DRAW_PEN_DEVICE='Wacom CTL-4100 Intuos S' ./bin/pen-test.sh
```

O comando abre uma página para teste e grava somente eventos recebidos pela aplicação em `.local/pen-test.json`, ignorado pelo Git. Não grava outras aplicações. A execução normal com `bin/draw.sh` não registra esses eventos. Cada sessão de teste substitui o diagnóstico anterior.

Faça traços fracos e fortes nos três modos de pressão, teste mouse, borracha, botões laterais e histórico e feche a janela ao terminar. O JSON registra ambiente, contagens, pressão, inclinação, inversão e botões recebidos; amostras detalhadas ficam limitadas a 4096, e os totais continuam contando. Dados são salvos ao terminar cada traço e ao encerrar.

A CTL-4100 conectada nesta validação anuncia pressão e dois botões laterais no driver Linux, sem eixos de inclinação nem ferramenta de borracha invertida. A validação física e as limitações estão registradas em [M2](docs/validation/M2.md). Os testes sintéticos são registrados separadamente.

`./bin/test.sh` executa as suítes da M1 e da M2; `./bin/test.sh --visual` também renderiza as cenas e gera capturas. A suíte M2 verifica pixels, interpolação, alfa, recorte, histórico, pressão simulada e integração com os controles. Os testes de regressão geram imagens com prefixo `regression-`, preservando as evidências originais da M1.
