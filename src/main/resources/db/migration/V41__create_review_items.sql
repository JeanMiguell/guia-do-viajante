-- Revisão: questões que o aluno errou voltam para ele até acertar duas vezes seguidas.
-- Separada de user_answers: revisar não muda a nota dos exercícios.

CREATE TABLE review_items (
    id UUID PRIMARY KEY,
    created_date_at TIMESTAMP NOT NULL,
    updated_date_at TIMESTAMP NOT NULL,
    user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    question_id UUID NOT NULL REFERENCES questions(id) ON DELETE CASCADE,
    -- acertos seguidos na revisão; com 2 a questão sai da lista
    correct_streak INT NOT NULL DEFAULT 0,
    times_wrong INT NOT NULL DEFAULT 1,
    mastered BOOLEAN NOT NULL DEFAULT FALSE,
    last_reviewed_at TIMESTAMP,
    CONSTRAINT uk_review_user_question UNIQUE (user_id, question_id)
);

CREATE INDEX idx_review_items_user ON review_items (user_id, mastered);

-- O que os alunos já erraram até agora entra na revisão.
-- Avaliações ficam de fora: são feitas uma vez e valem nota.
INSERT INTO review_items (id, created_date_at, updated_date_at, user_id, question_id, correct_streak, times_wrong, mastered)
SELECT gen_random_uuid(), ua.updated_date_at, ua.updated_date_at, ua.user_id, ua.question_id, 0, 1, FALSE
FROM user_answers ua
JOIN questions q ON q.id = ua.question_id
JOIN activities a ON a.id = q.activity_id
WHERE ua.is_correct = FALSE
  AND a.type <> 'ASSESSMENT'
  AND q.type IN ('MULTIPLE_CHOICE', 'TRUE_FALSE', 'FILL_IN_THE_BLANK')
ON CONFLICT (user_id, question_id) DO NOTHING;
