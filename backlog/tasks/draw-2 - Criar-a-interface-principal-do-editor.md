---
id: DRAW-2
title: Criar a interface principal do editor
status: Done
assignee:
  - Codex
created_date: '2026-12-05T12:17:00Z'
updated_date: '2026-12-05T12:33:00Z'
labels:
  - fundacao
milestone: m-0
dependencies:
  - DRAW-1
documentation:
  - README.md
priority: high
ordinal: 2000
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Estabelecer o espaço de trabalho para desenho e futura animação sem apresentar recursos ausentes como funcionais.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 Janela apresenta menu, barra de ferramentas, área central e painéis laterais.
- [x] #2 Redimensionar a janela mantém a área central utilizável no tamanho mínimo documentado.
- [x] #3 Ações ainda indisponíveis aparecem desabilitadas ou identificadas como futuras.
- [x] #4 Inspeção visual e uso de teclado documentados.
<!-- AC:END -->

## Implementation Plan

<!-- SECTION:PLAN:BEGIN -->
Montar interface nativa Control com menus, barra de navegação, ferramentas indisponíveis identificadas, painel de documento e rodapé; mínimo 960x640. Separar área central em CanvasView. Verificar layout renderizado e foco de teclado.
<!-- SECTION:PLAN:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
Interface nativa implementada e conferida em capturas 1280x800 e 960x640. Menu, ferramentas desabilitadas, área central, painéis e foco de teclado verificados por tests/m1_test.gd e inspeção visual. Evidências em docs/validation/.
<!-- SECTION:FINAL_SUMMARY:END -->
