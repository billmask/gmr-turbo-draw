---
id: DRAW-6
title: Validar a primeira milestone de ponta a ponta
status: Done
assignee:
  - Codex
created_date: '2026-12-05T12:17:00Z'
updated_date: '2026-12-05T12:35:00Z'
labels:
  - fundacao
milestone: m-0
dependencies:
  - DRAW-4
  - DRAW-5
documentation:
  - README.md
  - docs/validation/M1.md
priority: high
ordinal: 6000
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
A base só estará pronta quando puder ser reproduzida e usada por outra pessoa.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 Checkout limpo abre e executa seguindo exclusivamente o README.
- [x] #2 Fluxo iniciar, criar documento, navegar e encerrar é verificado sem erros.
- [x] #3 Verificações automatizadas e inspeções manuais têm comandos e resultados registrados.
- [x] #4 Limitações conhecidas e recursos futuros estão documentados.
<!-- AC:END -->

## Implementation Plan

<!-- SECTION:PLAN:BEGIN -->
Executar testes da cena real headless e com renderização gráfica; inspecionar capturas normal, mínima e diálogo. Reproduzir importação e execução em cópia limpa sem .godot/node_modules, usando somente comandos do README; registrar ambiente, resultados, limitações e auditoria dos critérios em docs/validation/M1.md.
<!-- SECTION:PLAN:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
M1 verificada: importação, editor e aplicativo gráfico em cópia fonte sem caches; 40 verificações finais headless e gráficas aprovadas; capturas normal/mínima/diálogo inspecionadas. Evidências, comandos e limitações em docs/validation/M1.md. Não houve commit ou publicação; a reprodução limpa corresponde aos fontes atuais.
<!-- SECTION:FINAL_SUMMARY:END -->
