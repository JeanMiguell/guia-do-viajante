-- =====================================================================
-- V36: legenda das imagens do conteúdo (P43).
-- A tela mostra a legenda abaixo da imagem; sem legenda, mostra
-- "Imagem ilustrativa", para o aluno não confundir com um registro da época.
-- =====================================================================

ALTER TABLE unit_contents ADD COLUMN image_caption VARCHAR(500);
