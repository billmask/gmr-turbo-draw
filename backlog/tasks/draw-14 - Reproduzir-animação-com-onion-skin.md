---
id: DRAW-14
title: Reproduzir animação com onion skin
status: Done
assignee:
  - Codex
created_date: '2026-12-05T12:17:00Z'
updated_date: '2026-12-05T18:13:00Z'
labels:
  - animacao
milestone: m-3
dependencies:
  - DRAW-13
documentation:
  - README.md
  - docs/validation/M4.md
priority: medium
ordinal: 14000
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
O animador precisa comparar poses e conferir o movimento.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 Reprodução respeita FPS e duração dos quadros e oferece loop.
- [x] #2 Onion skin distingue quadros anteriores e seguintes com opacidade ajustável.
- [x] #3 Onion skin não altera pixels nem aparece na exportação.
- [x] #4 Reprodução e alternância entre edição e preview são verificadas e documentadas.
<!-- AC:END -->

## Implementation Plan

<!-- SECTION:PLAN:BEGIN -->
Adicionar controlador de reprodução com relógio acumulado, FPS e duração por quadro, loop opcional e retorno à seleção de edição. Desabilitar edição durante preview e desenhar onion skin anterior/vermelho e seguinte/azul com opacidade ajustável, fora dos dados do documento. Verificar relógio por deltas conhecidos, alternância de modos e capturas renderizadas.
<!-- SECTION:PLAN:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
Implementado e validado na M4. Timeline e histórico, persistência v2 compatível com v1, reprodução e onion skin, sequência PNG com manifesto e substituição protegida. 304 verificações headless, 307 gráficas e cópia limpa aprovadas. Critérios e limites em docs/validation/M4.md.
<!-- SECTION:FINAL_SUMMARY:END -->
