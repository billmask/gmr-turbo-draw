---
id: DRAW-12
title: Importar e exportar imagens
status: Done
assignee:
  - Codex
created_date: '2026-12-05T12:17:00Z'
updated_date: '2026-12-05T14:27:00Z'
labels:
  - arquivos
milestone: m-2
dependencies:
  - DRAW-11
documentation:
  - README.md
  - docs/validation/M3.md
priority: medium
ordinal: 12000
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Permitir usar referências externas e compartilhar desenhos.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 PNG pode ser importado como camada.
- [x] #2 Exportação PNG preserva dimensões e transparência da composição.
- [x] #3 Falhas de leitura ou escrita são informadas sem perder o trabalho.
- [x] #4 Arquivos exportados são reabertos e comparados ao resultado esperado; uso documentado.
<!-- AC:END -->

## Implementation Plan

<!-- SECTION:PLAN:BEGIN -->
Importar PNG validado como nova camada recortada ao documento no canto superior esquerdo, sem redimensionar a página; exportar a composição PNG com alfa e dimensões exatas por temporário e rename. Usar diálogos de arquivo e mensagens claras, confirmar sobrescrita. Reabrir PNGs e comparar pixels, validar erros e histórico da importação.
<!-- SECTION:PLAN:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
PNG importado como camada ativa com alfa, recorte e undo/redo. Exportação da composição visível preserva dimensões/transparência e usa temporário; seletor confirma sobrescrita. Arquivos reabertos e comparados por bytes, com leitura independente Pillow e ZIP por Python. Falhas exibidas sem alterar documento. Uso documentado no README.
<!-- SECTION:FINAL_SUMMARY:END -->
