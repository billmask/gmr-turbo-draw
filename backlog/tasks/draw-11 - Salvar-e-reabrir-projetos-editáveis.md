---
id: DRAW-11
title: Salvar e reabrir projetos editáveis
status: Done
assignee:
  - Codex
created_date: '2026-12-05T12:17:00Z'
updated_date: '2026-12-05T14:27:00Z'
labels:
  - arquivos
milestone: m-2
dependencies:
  - DRAW-10
documentation:
  - README.md
  - docs/validation/M3.md
  - docs/project-format.md
priority: medium
ordinal: 11000
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
O trabalho precisa sobreviver ao encerramento preservando sua estrutura.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 Salvar e abrir preserva dimensões, camadas e pixels.
- [x] #2 Documento alterado solicita decisão antes de fechar ou substituir o trabalho.
- [x] #3 Falha de gravação e arquivo inválido mostram erro e preservam o documento atual.
- [x] #4 Formato tem versão documentada e ida e volta é verificada.
<!-- AC:END -->

## Implementation Plan

<!-- SECTION:PLAN:BEGIN -->
Criar formato .tdraw versionado como ZIP com manifesto JSON e blocos PNG, sem desserialização executável. Salvar por temporário e rename; validar integralmente antes de abrir. Manter estado de alterações e fluxo Salvar/Descartar/Cancelar antes de novo, abrir e sair. Integrar diálogos nativos Godot e atalhos; testar ida/volta, arquivos inválidos e falhas sem perda de documento.
<!-- SECTION:PLAN:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
Formato .tdraw v1 ZIP/JSON/PNG com leitura validada, temporário e rename, metadados e pixels preservados. Fluxos Salvar/Descartar/Cancelar, marca de alteração por estado, atalhos e seletores implementados. Ida e volta, versão inválida, falhas de gravação e cancelamento sem perda verificados. Formato em docs/project-format.md e evidências em docs/validation/M3.md.
<!-- SECTION:FINAL_SUMMARY:END -->
