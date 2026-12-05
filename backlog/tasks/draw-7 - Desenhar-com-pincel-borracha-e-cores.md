---
id: DRAW-7
title: Desenhar com pincel, borracha e cores
status: Done
assignee:
  - Codex
created_date: '2026-12-05T12:17:00Z'
updated_date: '2026-12-05T13:57:00Z'
labels:
  - desenho
milestone: m-1
dependencies:
  - DRAW-6
documentation:
  - README.md
  - docs/validation/M2.md
priority: medium
ordinal: 7000
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Entregar o primeiro fluxo de desenho à mão livre com mouse e caneta.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 Traços contínuos respeitam cor, tamanho e opacidade escolhidos.
- [x] #2 Borracha remove pixels preservando a transparência.
- [x] #3 Traços ficam restritos à página e controles da interface não desenham.
- [x] #4 Traços rápidos, curtos e nas bordas são verificados e controles documentados.
<!-- AC:END -->

## Implementation Plan

<!-- SECTION:PLAN:BEGIN -->
Implementar superfície raster esparsa em blocos de 64 px no DrawingDocument, motor de traços interpolados com composição alfa e borracha, renderização por blocos e controles de ferramenta/cor/tamanho/opacidade na interface. Preservar zoom/pan e recortar traços à página. Verificar pixels e eventos reais da cena, traços curtos/rápidos/bordas e inspecionar capturas.
<!-- SECTION:PLAN:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
Pincel, borracha, cor, diâmetro e opacidade implementados sobre blocos esparsos. Traços interpolados recortados à página, composição alfa e cobertura uniforme por gesto. 53 verificações M2 e 40 regressões aprovadas headless e gráfico; desenho real da Wacom e capturas inspecionados. Evidências em docs/validation/M2.md.
<!-- SECTION:FINAL_SUMMARY:END -->
