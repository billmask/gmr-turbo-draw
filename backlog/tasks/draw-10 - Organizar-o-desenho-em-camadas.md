---
id: DRAW-10
title: Organizar o desenho em camadas
status: Done
assignee:
  - Codex
created_date: '2026-12-05T12:17:00Z'
updated_date: '2026-12-05T14:27:00Z'
labels:
  - arquivos
milestone: m-2
dependencies:
  - DRAW-9
documentation:
  - README.md
  - docs/validation/M3.md
priority: medium
ordinal: 10000
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Separar partes do desenho facilita composição e edição.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 Criar, renomear, reordenar e excluir camadas funciona.
- [x] #2 Visibilidade e opacidade alteram a composição sem destruir pixels.
- [x] #3 Desenho e borracha afetam somente a camada ativa; histórico inclui operações de camada.
- [x] #4 Casos com camada oculta e última camada documentados e verificados.
<!-- AC:END -->

## Implementation Plan

<!-- SECTION:PLAN:BEGIN -->
Adicionar modelo de camada com blocos esparsos, composição com visibilidade/opacidade e seleção ativa. Preservar traços da M2 no alvo correto e incluir criação, nome, ordem, visibilidade, opacidade e exclusão no histórico existente. Oferecer painel de camadas, impedir desenho em camada oculta e exclusão da última camada. Verificar composição, isolamento e undo/redo por pixels e interface.
<!-- SECTION:PLAN:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
Camadas com IDs estáveis, composição por visibilidade/opacidade, seleção, nome, ordem, exclusão e histórico implementados. Pincel/borracha ficam presos à camada alvo; oculta bloqueia traços e última camada é preservada. 121 verificações M3 e 97 regressões aprovadas headless e gráfico; capturas 1280x800 e 960x640 inspecionadas. Evidências em docs/validation/M3.md.
<!-- SECTION:FINAL_SUMMARY:END -->
