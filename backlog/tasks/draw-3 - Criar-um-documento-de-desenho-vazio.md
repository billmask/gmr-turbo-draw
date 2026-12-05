---
id: DRAW-3
title: Criar um documento de desenho vazio
status: Done
assignee:
  - Codex
created_date: '2026-12-05T12:17:00Z'
updated_date: '2026-12-05T12:33:00Z'
labels:
  - fundacao
milestone: m-0
dependencies:
  - DRAW-2
documentation:
  - README.md
priority: high
ordinal: 3000
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
O usuário precisa definir a superfície sobre a qual irá trabalhar antes de desenhar.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 Novo documento aceita largura e altura em pixels e mostra a área correspondente.
- [x] #2 Dimensões inválidas ou acima do limite documentado são recusadas com mensagem clara.
- [x] #3 Transparência é distinguível do espaço externo à página.
- [x] #4 Casos válidos e inválidos são verificados e o fluxo de uso documentado.
<!-- AC:END -->

## Implementation Plan

<!-- SECTION:PLAN:BEGIN -->
Integrar diálogo Novo à interface DRAW-2 já criada. Validar inteiros de 1 a 8192 antes de substituir documento. Modelo Resource separado; mostrar dimensão e quadriculado de transparência. Verificar entradas inválidas e substituição por testes.
<!-- SECTION:PLAN:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
Diálogo de criação e modelo independente implementados. Entradas inválidas, limites 1..8192, preservação do documento anterior e fluxo Ctrl+N/Tab/Enter/Esc verificados. Página transparente conferida nas capturas; dimensões fora do limite exibem erro sem erro de script.
<!-- SECTION:FINAL_SUMMARY:END -->
