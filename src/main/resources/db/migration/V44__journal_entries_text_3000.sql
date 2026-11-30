-- Diário de bordo com formatação (negrito, destaque, subtítulos, listas):
-- a marcação ocupa espaço, então o banco aceita até 3000 caracteres.
-- O aluno continua limitado a 1000 caracteres de texto visível (controle no front).
ALTER TABLE journal_entries ALTER COLUMN text TYPE VARCHAR(3000);
