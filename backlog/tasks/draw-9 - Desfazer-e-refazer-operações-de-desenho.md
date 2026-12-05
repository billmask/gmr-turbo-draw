---
id: DRAW-9
title: Desfazer e refazer operações de desenho
status: Done
assignee:
  - Codex
created_date: '2026-12-05T12:17:00Z'
updated_date: '2026-12-05T13:57:00Z'
labels:
  - desenho
milestone: m-1
dependencies:
  - DRAW-7
documentation:
  - README.md
  - docs/validation/M2.md
priority: medium
ordinal: 9000
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
O usuário precisa corrigir traços sem perder o restante do trabalho.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 Cada traço corresponde a uma operação de desfazer.
- [x] #2 Refazer restaura o resultado e uma nova edição elimina o futuro descartado.
- [x] #3 Limite de histórico e atalhos documentados e sequência de operações verificada.
<!-- AC:END -->

## Implementation Plan

<!-- SECTION:PLAN:BEGIN -->
Registrar antes/depois somente dos blocos modificados por traço, um item por gesto; desfazer/refazer por botões e Ctrl+Z/Ctrl+Shift+Z/Ctrl+Y. Limitar histórico a 50 operações e 64 MiB, descartando as antigas; nova edição descarta redo. Testar sequência de pixels, borracha, gesto sem alteração, limite e atalhos; documentar.
<!-- SECTION:PLAN:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
Histórico por gesto com patches antes/depois de blocos, botões e Ctrl+Z/Ctrl+Y/Ctrl+Shift+Z. 50 operações e 64 MiB; nova edição elimina redo e gestos sem mudança não ocupam histórico. Sequências de pixels, borracha, perda de foco e limites testados. README e docs/validation/M2.md documentam comportamento e limites.
<!-- SECTION:FINAL_SUMMARY:END -->
