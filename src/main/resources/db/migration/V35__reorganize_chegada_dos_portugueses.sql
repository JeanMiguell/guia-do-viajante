-- =====================================================================
-- V35: evento "Chegada dos Portugueses" (complemento da V27/V28)
--  * as causas estavam na unidade 3 ("Impactos da Chegada"):
--    "Causas Políticas e Religiosas" vai para a unidade 1, com a questão
--    que cobra esse conteúdo (P22);
--  * "Causas Econômicas" repetia a 1ª página da unidade 1: vira a página
--    sobre os povos indígenas em 1500 (P22 e P24), com uma questão nova;
--  * dicas e explicações nos exercícios de fixação.
--
-- Cada mudança só acontece se o conteúdo ainda estiver como a V27/V28 deixou.
-- =====================================================================

-- ---------------------------------------------------------------------
-- 1. "Causas Políticas e Religiosas" -> unidade 1, logo após a página
--    sobre a Expansão Marítima (que já trata da causa econômica).
-- ---------------------------------------------------------------------

UPDATE unit_contents c SET updated_date_at = NOW(), page_order = c.page_order + 1
WHERE c.unit_id = (SELECT u.id FROM units u JOIN history_events e ON e.id = u.history_event_id
                   WHERE e.name = 'Chegada dos Portugueses' AND u.title = 'As Grandes Navegações' LIMIT 1)
  AND c.page_order >= 2
  AND EXISTS (SELECT 1 FROM unit_contents x
              JOIN units ux ON ux.id = x.unit_id
              WHERE ux.title = 'Impactos da Chegada' AND x.title = 'Causas Políticas e Religiosas'
                AND md5(x.content) = '5572e5dbb2a7f03e3946430e66db772f');

UPDATE unit_contents c SET updated_date_at = NOW(),
    title = 'Outras motivações: poder e religião',
    page_order = 2,
    unit_id = (SELECT u.id FROM units u JOIN history_events e ON e.id = u.history_event_id
               WHERE e.name = 'Chegada dos Portugueses' AND u.title = 'As Grandes Navegações' LIMIT 1)
WHERE c.title = 'Causas Políticas e Religiosas'
  AND md5(c.content) = '5572e5dbb2a7f03e3946430e66db772f';

UPDATE questions SET updated_date_at = NOW(),
    activity_id = (SELECT id FROM activities WHERE title = 'Exercícios de Fixação - As Grandes Navegações' LIMIT 1)
WHERE statement = 'Além da economia, qual outro objetivo motivava as navegações?'
  AND activity_id = (SELECT id FROM activities WHERE title = 'Exercícios de Fixação - Impactos da Chegada' LIMIT 1)
  AND EXISTS (SELECT 1 FROM unit_contents WHERE title = 'Outras motivações: poder e religião');


-- ---------------------------------------------------------------------
-- 2. "Causas Econômicas" -> "Os povos indígenas em 1500"
--    (abre a unidade 3, antes das consequências para esses povos).
-- ---------------------------------------------------------------------

UPDATE unit_contents SET updated_date_at = NOW(),
    title = 'Os povos indígenas em 1500',
    hint = '**Para lembrar:** em 1500 viviam aqui ==milhões de indígenas==, de centenas de povos, cada um com língua e costumes próprios.',
    content = $txt$Quando os portugueses chegaram, o território já era habitado por ==milhões de indígenas==, divididos em **centenas de povos** diferentes.

Esses povos não eram todos iguais:
- falavam **línguas diferentes**, de grupos como o ==tupi== e o ==macro-jê==;
- tinham **costumes, crenças** e formas de **organização** próprias;
- alguns viviam no **litoral**, como os **Tupinambá** e os **Tupiniquim**, e outros no **interior**.

Como viviam:
- praticavam a **agricultura**, plantando ==mandioca==, milho e batata-doce;
- **caçavam**, **pescavam** e coletavam frutos;
- conheciam profundamente as **plantas**, os **rios** e os **caminhos** da floresta.

> 💡 **Curiosidade:** muitas coisas do nosso dia a dia vêm dos povos indígenas: a **rede de dormir**, a **farinha de mandioca**, o hábito do **banho diário** e palavras como ==pipoca==, **jabuti** e **capim**.$txt$
WHERE title = 'Causas Econômicas'
  AND md5(content) = '3a02845fa83795154df40326bf05a649';

-- Unidade 3 fica: povos indígenas (1) -> consequências (2) -> colonização (3).
UPDATE unit_contents c SET updated_date_at = NOW(),
    page_order = CASE c.title
        WHEN 'Os povos indígenas em 1500' THEN 1
        WHEN 'Consequências para os Povos Indígenas' THEN 2
        WHEN 'Início da Colonização' THEN 3
    END
WHERE c.title IN ('Os povos indígenas em 1500', 'Consequências para os Povos Indígenas', 'Início da Colonização')
  AND c.unit_id = (SELECT u.id FROM units u JOIN history_events e ON e.id = u.history_event_id
                   WHERE e.name = 'Chegada dos Portugueses' AND u.title = 'Impactos da Chegada' LIMIT 1)
  AND EXISTS (SELECT 1 FROM unit_contents WHERE title = 'Os povos indígenas em 1500');

-- Questão nova sobre a página nova (4 alternativas plausíveis).
INSERT INTO questions (id, created_date_at, updated_date_at, activity_id, statement, type, hint, explanation)
SELECT gen_random_uuid(), NOW(), NOW(), a.id,
       'Como eram os povos indígenas que viviam no território quando os portugueses chegaram?',
       'MULTIPLE_CHOICE',
       'Lembre-se de que eram centenas de povos diferentes, com línguas próprias.',
       'Eram centenas de povos, com línguas, costumes e formas de organização próprias. Muitos praticavam a agricultura, como o plantio de mandioca.'
FROM activities a
WHERE a.title = 'Exercícios de Fixação - Impactos da Chegada'
  AND EXISTS (SELECT 1 FROM unit_contents WHERE title = 'Os povos indígenas em 1500')
  AND NOT EXISTS (
      SELECT 1 FROM questions q
      WHERE q.activity_id = a.id
        AND q.statement = 'Como eram os povos indígenas que viviam no território quando os portugueses chegaram?'
  );

INSERT INTO answers (id, created_date_at, updated_date_at, question_id, text, is_correct)
SELECT gen_random_uuid(), NOW() + (v.ord * INTERVAL '1 second'), NOW(), q.id, v.text, v.correct
FROM questions q
CROSS JOIN (VALUES
    (0, 'Eram centenas de povos, com línguas e costumes diferentes', TRUE),
    (1, 'Formavam um único povo, com a mesma língua em todo o território', FALSE),
    (2, 'Viviam apenas da caça, sem praticar nenhuma agricultura', FALSE),
    (3, 'Já conheciam os europeus por causa de viagens anteriores ao Brasil', FALSE)
) AS v(ord, text, correct)
WHERE q.statement = 'Como eram os povos indígenas que viviam no território quando os portugueses chegaram?'
  AND NOT EXISTS (SELECT 1 FROM answers a WHERE a.question_id = q.id);


-- ---------------------------------------------------------------------
-- 3. Exercícios de fixação: dica (pista) e explicação da resposta
-- ---------------------------------------------------------------------

UPDATE questions q SET updated_date_at = NOW(),
    hint = COALESCE(q.hint, v.hint),
    explanation = COALESCE(q.explanation, v.explanation)
FROM (VALUES
    ('Por que os europeus buscavam novas rotas marítimas no século XV?',
     'Lembre-se da pimenta, do cravo e da canela, e de quem controlava esse comércio.',
     'As especiarias chegavam caras por rotas controladas por árabes e italianos. Buscar novas rotas permitia comprá-las direto da fonte.'),
    ('Qual foi uma consequência importante da Expansão Marítima?',
     'Pense no que acontece quando navegadores passam a cruzar oceanos.',
     'A Expansão Marítima ampliou o contato entre a Europa, a África, a Ásia e a América.'),
    ('Além da economia, qual outro objetivo motivava as navegações?',
     'Os reis queriam mais poder e a Igreja queria levar sua fé a outros povos.',
     'Além do lucro, havia motivações políticas (expandir territórios) e religiosas (espalhar o cristianismo).'),
    ('Qual instrumento de navegação foi essencial para orientar os portugueses em alto mar?',
     'Um deles tem uma agulha que aponta sempre para o norte.',
     'A bússola indicava a direção, e o astrolábio ajudava a calcular a posição pela altura dos astros.'),
    ('Por que os portugueses usaram a "volta do mar"?',
     'A frota se afastava da costa africana. O que ela ganhava com isso?',
     'Afastando-se da costa africana, a frota aproveitava melhor os ventos e as correntes, navegando com mais rapidez e segurança.'),
    ('Qual era o principal tipo de navio da frota de Cabral, usado para carga na rota das Índias?',
     'Eram navios grandes, feitos para carregar mercadorias.',
     'A frota tinha principalmente naus, navios grandes para carga. As caravelas, mais leves, eram usadas para exploração.'),
    ('Qual era o objetivo oficial da viagem de Cabral?',
     'Lembre-se do destino que aparecia nos planos da Coroa portuguesa.',
     'O objetivo oficial era chegar às Índias e estabelecer relações comerciais. A chegada ao Brasil aconteceu no caminho.'),
    ('Por que a chegada dos portugueses, em 1500, é considerada o começo do contato que levaria à colonização?',
     'O que os europeus passaram a fazer com os recursos e o território depois da chegada?',
     'A partir da chegada, os portugueses passaram a explorar os recursos e ocupar o território, dando início à colonização.'),
    ('Qual foi um impacto para os povos indígenas?',
     'Lembre-se da caixa "Importante" sobre doenças e terras.',
     'Os indígenas sofreram com conflitos, doenças trazidas pelos europeus e a perda de suas terras e de sua autonomia.')
) AS v(statement, hint, explanation)
WHERE q.statement = v.statement
  AND (q.hint IS NULL OR q.explanation IS NULL)
  AND q.activity_id IN (
      SELECT a.id FROM activities a
      JOIN units u ON u.id = a.unit_id
      JOIN history_events e ON e.id = u.history_event_id
      WHERE e.name = 'Chegada dos Portugueses'
  );
