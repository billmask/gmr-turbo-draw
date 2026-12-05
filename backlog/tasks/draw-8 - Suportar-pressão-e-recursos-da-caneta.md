---
id: DRAW-8
title: Suportar pressão e recursos da caneta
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
ordinal: 8000
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
A referência Wacom significa usar uma mesa digitalizadora conectada ao computador; recursos dependem do dispositivo e do sistema.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 Pressão pode controlar tamanho ou opacidade e ser desativada.
- [x] #2 Mouse permanece utilizável quando pressão não está disponível.
- [x] #3 Inclinação, botão lateral e ponta de borracha têm suporte avaliado e limitações explícitas.
- [x] #4 Teste físico registra dispositivo, sistema, versão do Godot e resultado; simulação não conta como validação física.
<!-- AC:END -->

## Implementation Plan

<!-- SECTION:PLAN:BEGIN -->
Integrar pressão de InputEventMouseMotion com modos desligado/tamanho/opacidade, fallback de mouse e diagnóstico local de eventos da aplicação. Usuário identifica dispositivo Wacom CTL-4100 Intuos S conectado; avaliar capacidades via sistema e registrar sessão física com identificação fornecida e resultado do usuário. Testar eventos sintéticos separadamente da evidência física. Avaliar inclinação, botão lateral e ponta invertida sem prometer capacidades ausentes.
<!-- SECTION:PLAN:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
Modos pressão desligada/tamanho/opacidade, fallback de mouse, diagnóstico opt-in e rotas para ponta invertida/botão direito implementados. Sessão física do usuário com CTL-4100, Godot 4.7.2 e Arch/X11 registrou pressão 0.0091..1.0; resumo e captura preservados. Driver sem tilt ou eraser invertido; botões laterais anunciados mas sem evento lateral observado. Limitações físicas e testes sintéticos diferenciados em docs/validation/M2.md.
<!-- SECTION:FINAL_SUMMARY:END -->
