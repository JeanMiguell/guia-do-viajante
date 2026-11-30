-- Dica exibida ao aluno durante o exercício (opcional).
ALTER TABLE questions ADD COLUMN hint TEXT;

-- Explicação exibida ao aluno somente depois que ele responde (opcional).
ALTER TABLE questions ADD COLUMN explanation TEXT;
