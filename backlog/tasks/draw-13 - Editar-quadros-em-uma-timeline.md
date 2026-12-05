---
id: DRAW-13
title: Editar quadros em uma timeline
status: Done
assignee:
  - Codex
created_date: '2026-12-05T12:17:00Z'
updated_date: '2026-12-05T18:13:00Z'
labels:
  - animacao
milestone: m-3
dependencies:
  - DRAW-11
documentation:
  - README.md
  - docs/validation/M4.md
priority: medium
ordinal: 13000
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Transformar desenhos em animação quadro a quadro preservando as camadas.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 Timeline permite criar, selecionar, duplicar, ordenar e excluir quadros.
- [x] #2 Quadros duplicados podem ser editados independentemente.
- [x] #3 Salvar e reabrir preserva quadros, ordem e duração.
- [x] #4 Histórico e casos de primeiro e último quadro são verificados e documentados.
<!-- AC:END -->

## Implementation Plan

<!-- SECTION:PLAN:BEGIN -->
Adicionar quadros com IDs estáveis, camadas independentes e duração em exposições/FPS; timeline para seleção/criação/duplicação/ordem/exclusão, com histórico e último quadro protegido. Evoluir .tdraw para v2 com leitura compatível v1 e validação de limites compartilhados; testar cópias independentes, undo/redo e ida/volta.
<!-- SECTION:PLAN:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
Implementado e validado na M4. Timeline e histórico, persistência v2 compatível com v1, reprodução e onion skin, sequência PNG com manifesto e substituição protegida. 304 verificações headless, 307 gráficas e cópia limpa aprovadas. Critérios e limites em docs/validation/M4.md.
<!-- SECTION:FINAL_SUMMARY:END -->
