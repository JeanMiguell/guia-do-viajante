-- Diário de bordo: o aluno escreve o que aprendeu em cada evento; o professor lê.

CREATE TABLE journal_entries (
    id UUID PRIMARY KEY,
    created_date_at TIMESTAMP NOT NULL,
    updated_date_at TIMESTAMP NOT NULL,
    user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    history_event_id UUID NOT NULL REFERENCES history_events(id) ON DELETE CASCADE,
    text VARCHAR(1000) NOT NULL,
    CONSTRAINT uk_journal_user_event UNIQUE (user_id, history_event_id)
);
