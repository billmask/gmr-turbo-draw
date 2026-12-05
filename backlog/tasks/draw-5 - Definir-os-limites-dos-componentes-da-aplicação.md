---
id: DRAW-5
title: Definir os limites dos componentes da aplicação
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
ordinal: 5000
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Desenho, documentos e animação precisam evoluir sem misturar estado do documento e controles da interface.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 Documento descreve responsabilidades de interface, documento, ferramentas, histórico e animação.
- [x] #2 Estado persistente e estado temporário da visualização são diferenciados.
- [x] #3 Extensões previstas para camadas e quadros estão descritas sem exigir sua implementação na M1.
<!-- AC:END -->

## Implementation Plan

<!-- SECTION:PLAN:BEGIN -->
Documentar limites entre modelo persistente, visualização temporária e interface; descrever evolução de ferramentas, histórico, camadas e animação em docs/architecture.md e referenciar no README.
<!-- SECTION:PLAN:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
docs/architecture.md descreve componentes atuais, separação entre documento e visualização, responsabilidades futuras de ferramentas e histórico e extensão para camadas e quadros. README referencia arquitetura e limitações.
<!-- SECTION:FINAL_SUMMARY:END -->
