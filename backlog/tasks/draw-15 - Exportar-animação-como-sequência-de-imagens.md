---
id: DRAW-15
title: Exportar animação como sequência de imagens
status: Done
assignee:
  - Codex
created_date: '2026-12-05T12:17:00Z'
updated_date: '2026-12-05T18:13:00Z'
labels:
  - animacao
milestone: m-3
dependencies:
  - DRAW-12
  - DRAW-14
documentation:
  - README.md
  - docs/validation/M4.md
priority: medium
ordinal: 15000
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Entregar a animação em formato utilizável fora do editor.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 Sequência PNG exportada respeita ordem e dimensões dos quadros.
- [x] #2 Nomes têm numeração ordenável e FPS ou durações acompanham a sequência.
- [x] #3 Sobrescrita e falha parcial são informadas ao usuário.
- [x] #4 Sequência é reconstruída e conferida contra a reprodução; fluxo documentado.
<!-- AC:END -->

## Implementation Plan

<!-- SECTION:PLAN:BEGIN -->
Exportar sequência PNG numerada e manifesto JSON com FPS, durações e IDs, em diretório dedicado criado por staging. Destino existente pede confirmação; falhas removem staging e preservam sequência anterior ou informam pasta residual. Reabrir PNGs e reconstruir ordem/tempo comparando com preview, garantindo ausência de onion skin. Integrar seletor e documentar.
<!-- SECTION:PLAN:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
Implementado e validado na M4. Timeline e histórico, persistência v2 compatível com v1, reprodução e onion skin, sequência PNG com manifesto e substituição protegida. 304 verificações headless, 307 gráficas e cópia limpa aprovadas. Critérios e limites em docs/validation/M4.md.
<!-- SECTION:FINAL_SUMMARY:END -->
