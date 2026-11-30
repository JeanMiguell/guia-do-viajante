-- =====================================================================
-- V28
-- 1. O "Para lembrar" deixa o corpo do texto e passa a ser o campo hint,
--    revelado quando o aluno interage com a imagem (substitui a antiga "Dica").
-- 2. Exercícios que cobravam assunto não ensinado na própria unidade.
-- =====================================================================


-- ---------------------------------------------------------------------
-- 1. "Para lembrar" -> hint (páginas formatadas na V27)
-- ---------------------------------------------------------------------

UPDATE unit_contents SET
    updated_date_at = NOW(),
    hint = '**Para lembrar:** ' || substring(content from '> 💡 \*\*Para lembrar:\*\* (.*)$'),
    content = regexp_replace(content, '\s*> 💡 \*\*Para lembrar:\*\* .*$', '')
WHERE content LIKE '%> 💡 **Para lembrar:** %';

-- Página que usa a caixa "Importante" no corpo (informação essencial, continua visível)
UPDATE unit_contents SET
    updated_date_at = NOW(),
    hint = '**Para lembrar:** a chegada dos portugueses trouxe conflitos, exploração e a imposição de novos costumes aos povos indígenas.'
WHERE title = 'Consequências para os Povos Indígenas'
  AND hint LIKE 'Dica:%'
  AND content LIKE '%> ⚠️ **Importante:**%';


-- Página formatada sem caixa "Para lembrar" na V27
UPDATE unit_contents SET
    updated_date_at = NOW(),
    hint = '**Para lembrar:** comprar as especiarias ==direto da fonte== reduzia custos e aumentava os lucros dos reinos europeus.'
WHERE title = 'Causas Econômicas'
  AND hint LIKE 'Dica:%';


-- ---------------------------------------------------------------------
-- 2a. Instrumentos de navegação só são ensinados na unidade 2
--     ("Tecnologias de Navegação"): a questão passa para o exercício dela.
-- ---------------------------------------------------------------------

UPDATE questions SET
    updated_date_at = NOW(),
    activity_id = (SELECT id FROM activities WHERE title = 'Exercícios de Fixação - A Jornada até o Brasil' LIMIT 1)
WHERE statement = 'Qual instrumento de navegação foi essencial para orientar os portugueses em alto mar?'
  AND activity_id = (SELECT id FROM activities WHERE title = 'Exercícios de Fixação - As Grandes Navegações' LIMIT 1)
  AND EXISTS (SELECT 1 FROM activities WHERE title = 'Exercícios de Fixação - A Jornada até o Brasil');

-- Com a lacuna da bússola na unidade 2, a múltipla escolha "Qual fator permitiu a
-- navegação em longas distâncias?" (resposta: bússola) ficaria redundante.
-- Passa a cobrar os tipos de navio da frota, ensinados na mesma página.
UPDATE answers SET updated_date_at = NOW(), text = 'Naus'
WHERE text = 'Uso de instrumentos como bússola'
  AND question_id IN (SELECT id FROM questions WHERE statement = 'Qual fator permitiu a navegação em longas distâncias?');
UPDATE answers SET updated_date_at = NOW(), text = 'Caravelas'
WHERE text = 'Uso de mapas modernos'
  AND question_id IN (SELECT id FROM questions WHERE statement = 'Qual fator permitiu a navegação em longas distâncias?');
UPDATE answers SET updated_date_at = NOW(), text = 'Navios a vapor'
WHERE text = 'Uso de motores a vapor'
  AND question_id IN (SELECT id FROM questions WHERE statement = 'Qual fator permitiu a navegação em longas distâncias?');
UPDATE questions SET
    updated_date_at = NOW(),
    statement = 'Qual era o principal tipo de navio da frota de Cabral, usado para carga na rota das Índias?',
    explanation = 'A frota tinha principalmente naus, navios grandes para carga. As caravelas, mais leves, eram usadas para exploração.'
WHERE statement = 'Qual fator permitiu a navegação em longas distâncias?';

-- No lugar, a unidade 1 ganha uma questão sobre o próprio conteúdo
-- ("O Primeiro Contato com o Território").
INSERT INTO questions (id, created_date_at, updated_date_at, activity_id, statement, type, hint, explanation)
SELECT gen_random_uuid(), NOW(), NOW(), a.id,
       'Quem escreveu a carta ao rei de Portugal descrevendo a nova terra e seus habitantes?',
       'FILL_IN_THE_BLANK',
       'Ele era o escrivão da frota de Cabral.',
       'Pero Vaz de Caminha, escrivão da frota, registrou o primeiro contato em uma carta ao rei, um dos primeiros relatos escritos sobre o território brasileiro.'
FROM activities a
WHERE a.title = 'Exercícios de Fixação - As Grandes Navegações'
  AND NOT EXISTS (
      SELECT 1 FROM questions q
      WHERE q.activity_id = a.id
        AND q.statement = 'Quem escreveu a carta ao rei de Portugal descrevendo a nova terra e seus habitantes?'
  );

INSERT INTO answers (id, created_date_at, updated_date_at, question_id, text, is_correct)
SELECT gen_random_uuid(), NOW() + (v.ord * INTERVAL '1 second'), NOW(), q.id, v.text, TRUE
FROM questions q
CROSS JOIN (VALUES (0, 'Pero Vaz de Caminha'), (1, 'Caminha'), (2, 'Pero Vaz')) AS v(ord, text)
WHERE q.statement = 'Quem escreveu a carta ao rei de Portugal descrevendo a nova terra e seus habitantes?'
  AND NOT EXISTS (SELECT 1 FROM answers a WHERE a.question_id = q.id AND a.text = v.text);


-- ---------------------------------------------------------------------
-- 2b. "Reino Unido" (1815) era cobrado mas não aparecia em nenhum conteúdo.
-- ---------------------------------------------------------------------

UPDATE unit_contents SET
    updated_date_at = NOW(),
    content = REPLACE(content,
        'como a abertura dos portos e a criação de instituições.',
        'como a abertura dos portos e a criação de instituições. Em 1815, o Brasil foi elevado à categoria de Reino Unido a Portugal e Algarves, deixando de ser colônia.')
WHERE title = 'A presença da Corte no Brasil'
  AND content LIKE '%como a abertura dos portos e a criação de instituições.%'
  AND content NOT LIKE '%Em 1815, o Brasil foi elevado%';

INSERT INTO answers (id, created_date_at, updated_date_at, question_id, text, is_correct)
SELECT gen_random_uuid(), NOW() + INTERVAL '1 second', NOW(), q.id, v.text, TRUE
FROM questions q
CROSS JOIN (VALUES ('Reino Unido a Portugal e Algarves'), ('Reino Unido de Portugal, Brasil e Algarves')) AS v(text)
WHERE q.statement = 'Em 1815, o Brasil foi elevado à categoria de ___________, deixando de ser colônia.'
  AND q.type = 'FILL_IN_THE_BLANK'
  AND NOT EXISTS (SELECT 1 FROM answers a WHERE a.question_id = q.id AND a.text = v.text);
