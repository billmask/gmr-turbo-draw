# Limites dos componentes

## Implementado na M1

- `scenes/main.tscn`: entrada visual do aplicativo. É aberta pelo editor e por `bin/draw.sh`.
- `scripts/ui/editor.gd`: composição dos controles, menus, diálogo de novo documento, foco e atalhos. Valida a solicitação antes de substituir o documento atual e atualiza sua identificação na interface.
- `scripts/model/drawing_document.gd`: Resource com dimensões em pixels e validação independente da interface. Na M1 representa uma superfície vazia e transparente; não aloca uma imagem de 8192 × 8192 só para mostrar a página.
- `scripts/ui/canvas_view.gd`: apresenta o documento e controla sua transformação na tela. O quadriculado é um indicador visual de transparência, não conteúdo do documento. O desenho do quadriculado é limitado à região visível.
- `tests/m1_test.gd`: executa a cena de produção e injeta eventos de teclado e mouse pelo sistema de entrada do Godot. Verifica comportamento e geometria; com renderização gráfica também salva capturas.

O documento possui estado que futuramente será persistido: dimensões e, nas próximas etapas, pixels, camadas e quadros. Zoom, deslocamento, ajuste à janela, foco, abertura de diálogos e pan são estado temporário da interface. Navegar não modifica o Resource do documento. Criar um documento válido cria outro Resource; uma entrada inválida conserva o anterior.

## Evolução prevista

Ferramentas de desenho (M2) receberão coordenadas do documento, convertidas pela visualização, e atuarão somente dentro de seus limites. Controles de menu e painéis não devem gerar traços. Pressão e outros dados da caneta serão tratados na entrada das ferramentas; o suporte físico exige verificação própria.

O histórico (M2) deverá registrar operações de edição concluídas, como um traço inteiro. Mudanças de visualização não devem ocupar o histórico. A M1 não implementa histórico nem uma API especulativa para ele.

Camadas (M3) pertencerão ao documento, com ordem, visibilidade, opacidade e conteúdo. O estado de composição deverá ser preservado ao salvar. A persistência terá formato versionado; ainda não existe formato de arquivo próprio.

Quadros e durações (M4) pertencerão ao documento. Seleção da timeline, reprodução e onion skin serão controles de visualização. Onion skin nunca será gravado nos pixels nem incluído na exportação. A separação atual permite acrescentar esses componentes sem armazenar a animação nos controles da interface.

## Limites ao concluir a M1 (registro histórico)

Somente um documento vazio por vez. A M1 não contém pincel, borracha, pressão, camadas editáveis, salvamento, reprodução ou exportação. Essas ações estão desabilitadas ou identificadas com a milestone correspondente. O limite de 8192 pixels por dimensão na criação é uma regra inicial de entrada, não uma promessa de desempenho para futuras imagens, camadas ou animações desse tamanho.

## Implementado na M2

`DrawingDocument` agora contém pixels em blocos esparsos de 64 × 64, alocados apenas quando tocados por um traço. Um documento vazio grande permanece leve. Pixels fora das dimensões permanecem transparentes, inclusive nas bordas de blocos parciais.

`scripts/drawing/stroke.gd` representa um gesto de edição. Interpola os pontos e a pressão, recorta os segmentos antes de rasterizar e calcula cobertura com antialiasing. A máscara de cobertura máxima impede que amostras sobrepostas de um único traço aumentem artificialmente a opacidade. A tinta usa composição alfa sobre os pixels anteriores ao gesto; a borracha multiplica o alfa anterior pelo complemento da cobertura. O motor é independente da visualização e da seleção de cor.

Durante o gesto, os blocos anteriores e as máscaras ficam na sessão do traço. Ao encerrar, somente os blocos realmente modificados entram no histórico com seus estados antes/depois. Blocos totalmente transparentes são liberados. O documento gerencia desfazer/refazer e o orçamento de 50 operações/64 MiB. Novas edições descartam o redo; gestos sem mudança não consomem histórico. Se um único traço ultrapassar o orçamento, a edição permanece mas o histórico desse gesto é descartado.

`CanvasView` converte coordenadas entre janela, tela e documento, inicia traços apenas na página e captura o gesto até soltar, inclusive fora da área central. Preserva pan, zoom e navegação sem desenhar. Blocos modificados atualizam suas texturas no próximo redesenho, evitando upload da imagem inteira. A interface mantém seleção de ferramenta, cor, tamanho, opacidade e modo de pressão como estado temporário.

`scripts/drawing/pen_diagnostics.gd` coleta eventos apenas quando iniciado explicitamente com `--pen-test`. O modelo informado vem de `TURBO_DRAW_PEN_DEVICE`, sem assumir que qualquer mouse é uma Wacom. O diagnóstico reúne pressão, inclinação e botões sem afirmar validação física com base em eventos simulados. A execução normal não grava telemetria.

Camadas, persistência e animação continuam sendo trabalho futuro. No estado atual, os pixels são conteúdo de uma única superfície. O documento é a futura fronteira de persistência; as texturas da visualização e as máscaras temporárias do gesto não serão parte do formato editável.
