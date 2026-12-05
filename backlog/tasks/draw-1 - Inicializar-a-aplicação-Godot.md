---
id: DRAW-1
title: Inicializar a aplicação Godot
status: Done
assignee:
  - Codex
created_date: '2026-12-05T12:17:00Z'
updated_date: '2026-12-05T12:29:00Z'
labels:
  - fundacao
milestone: m-0
dependencies: []
documentation:
  - README.md
priority: high
ordinal: 1000
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
O projeto precisa de uma base reproduzível para iniciar o editor desktop neste repositório.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 Versão do Godot e comandos de abertura e execução documentados no README.
- [x] #2 Projeto abre no editor e executa uma janela principal sem erros de scripts.
- [x] #3 Estrutura de cenas, scripts, recursos e testes documentada; arquivos gerados pelo Godot ignorados.
- [x] #4 Importação e inicialização headless verificadas com saída registrada.
<!-- AC:END -->

## Implementation Plan

<!-- SECTION:PLAN:BEGIN -->
Criar project.godot e cena principal Control com Godot 4.7.2, renderizador Compatibility, limites da janela e launcher. Validar importação e execução headless; registrar comandos no README.
<!-- SECTION:PLAN:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
Base Godot 4.7.2 criada, com cena Control, renderizador Compatibility e launcher bin/draw.sh. Importação do editor, inicialização headless e abertura OpenGL verificadas em docs/validation/{import,startup,window}.txt; configurações isoladas em /tmp durante validação.
<!-- SECTION:FINAL_SUMMARY:END -->
