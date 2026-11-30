-- Questões de arrastar blocos:
--  * ORDER (pôr em ordem): cada bloco é uma resposta; "position" é o lugar certo dele (1, 2, 3...).
--  * DRAG_BLANKS (arrastar para as lacunas): as respostas certas têm "position" = número da lacuna;
--    as que sobram (distratores) ficam com is_correct = false e position nula.
ALTER TABLE answers ADD COLUMN position INTEGER;
