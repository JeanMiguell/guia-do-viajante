-- =====================================================================
-- V26: correções de precisão histórica no conteúdo e revisão dos exercícios.
-- Alternativas são atualizadas no lugar (não apagadas), pois user_answers
-- referencia answers.id.
-- =====================================================================


-- =====================================================================
-- 1. CONTEÚDO DAS UNIDADES
-- =====================================================================

UPDATE unit_contents SET updated_date_at = NOW(), content = REPLACE(content,
    'as caravelas eram navios leves e rápidos, ideais para longas viagens.',
    'a frota de Cabral tinha principalmente naus, navios grandes para carga na rota das Índias, e algumas caravelas, mais leves, usadas para exploração.')
WHERE content LIKE '%as caravelas eram navios leves e rápidos, ideais para longas viagens.%';

UPDATE unit_contents SET updated_date_at = NOW(), content = REPLACE(content,
    'a família real portuguesa, liderada por Dom João VI,',
    'a família real portuguesa, liderada pelo príncipe regente Dom João (que só se tornaria Dom João VI em 1816),')
WHERE content LIKE '%a família real portuguesa, liderada por Dom João VI,%';

UPDATE unit_contents SET updated_date_at = NOW(), content = REPLACE(content,
    'Uma das primeiras medidas tomadas por Dom João VI no Brasil foi',
    'Uma das primeiras medidas tomadas pelo príncipe regente Dom João, ainda em Salvador, foi')
WHERE content LIKE '%Uma das primeiras medidas tomadas por Dom João VI no Brasil foi%';

UPDATE unit_contents SET updated_date_at = NOW(), content = REPLACE(content,
    'Aantes das invasões',
    'Antes das invasões')
WHERE content LIKE '%Aantes das invasões%';

UPDATE unit_contents SET updated_date_at = NOW(), content = REPLACE(content,
    'Em 1630, os holandeses iniciaram uma nova invasão',
    'Em 1630, a Companhia das Índias Ocidentais, empresa holandesa, iniciou uma nova invasão')
WHERE content LIKE '%Em 1630, os holandeses iniciaram uma nova invasão%';

UPDATE unit_contents SET updated_date_at = NOW(), content = REPLACE(content,
    'Após a expulsão, essas dívidas permaneceram, causando dificuldades econômicas e instabilidade na região.',
    'Após a saída de Nassau, em 1644, a Companhia passou a cobrar essas dívidas com rigor, o que foi um dos estopins da Insurreição Pernambucana, em 1645.')
WHERE content LIKE '%Após a expulsão, essas dívidas permaneceram, causando dificuldades econômicas e instabilidade na região.%';

UPDATE unit_contents SET updated_date_at = NOW(), content = REPLACE(content,
    'Em 1821, Dom João VI retornou a Portugal',
    'Após a Revolução Liberal do Porto (1820), as Cortes exigiram a volta do rei, e em 1821 Dom João VI retornou a Portugal')
WHERE content LIKE '%Em 1821, Dom João VI retornou a Portugal%';

UPDATE unit_contents SET updated_date_at = NOW(), content = REPLACE(content,
    'ainda houve conflitos em algumas regiões até que a independência fosse consolidada.',
    'ainda houve conflitos em regiões como a Bahia, onde a independência só se completou em 2 de julho de 1823, e o Grão-Pará, que aderiu em agosto de 1823.')
WHERE content LIKE '%ainda houve conflitos em algumas regiões até que a independência fosse consolidada.%';

UPDATE unit_contents SET updated_date_at = NOW(), content = REPLACE(content,
    'Após a independência, o Brasil se tornou uma monarquia, com Dom Pedro I como imperador.',
    'Após a independência, o Brasil se tornou uma monarquia, com Dom Pedro I como imperador. Em 1824, ele outorgou a primeira Constituição, que criou o Poder Moderador, exclusivo do imperador.')
WHERE content LIKE '%Após a independência, o Brasil se tornou uma monarquia, com Dom Pedro I como imperador.%';

UPDATE unit_contents SET updated_date_at = NOW(), content = REPLACE(content,
    'Em 1888, ela assinou a Lei Áurea, que colocou fim oficial à escravidão no Brasil.',
    'Em 13 de maio de 1888, ela assinou a Lei Áurea, que colocou fim oficial à escravidão no Brasil. Antes disso, Ceará e Amazonas já haviam abolido a escravidão em 1884.')
WHERE content LIKE '%Em 1888, ela assinou a Lei Áurea, que colocou fim oficial à escravidão no Brasil.%';

UPDATE unit_contents SET updated_date_at = NOW(), content = REPLACE(content,
    'substituindo o poder centralizado do imperador por uma estrutura baseada em representantes eleitos.',
    'substituindo o imperador e o Poder Moderador por um presidente eleito e adotando o federalismo, que deu mais autonomia aos estados.')
WHERE content LIKE '%substituindo o poder centralizado do imperador por uma estrutura baseada em representantes eleitos.%';

UPDATE unit_contents SET updated_date_at = NOW(), content = REPLACE(content,
    'O voto não era universal e muitos grupos, como mulheres e pessoas de baixa renda, estavam excluídos do processo político.',
    'O voto não era universal: mulheres e analfabetos, que eram a maioria da população, estavam excluídos, e o voto era aberto, o que facilitava pressões e fraudes.')
WHERE content LIKE '%O voto não era universal e muitos grupos, como mulheres e pessoas de baixa renda, estavam excluídos do processo político.%';


-- =====================================================================
-- 2. ENUNCIADOS
-- =====================================================================

UPDATE questions SET updated_date_at = NOW(),
    statement = 'Por que a chegada dos portugueses, em 1500, é considerada o começo do contato que levaria à colonização?'
WHERE statement = 'Por que a chegada dos portugueses marcou o início da colonização?';

UPDATE questions SET updated_date_at = NOW(),
    statement = 'Qual era o objetivo oficial da viagem de Cabral?'
WHERE statement = 'Qual era o verdadeiro objetivo da viagem de Cabral?';


-- =====================================================================
-- 3. LACUNAS: respostas alternativas aceitas
--    (o backend compara ignorando maiúsculas, acentos e espaços extras)
-- =====================================================================

INSERT INTO answers (id, created_date_at, updated_date_at, question_id, text, is_correct)
SELECT gen_random_uuid(), NOW() + INTERVAL '1 second', NOW(), q.id, v.text, TRUE
FROM questions q
CROSS JOIN (VALUES ('Astrolábio')) AS v(text)
WHERE q.statement = 'Qual instrumento de navegação foi essencial para orientar os portugueses em alto mar?'
  AND q.type = 'FILL_IN_THE_BLANK'
  AND NOT EXISTS (SELECT 1 FROM answers a WHERE a.question_id = q.id AND a.text = v.text);

INSERT INTO answers (id, created_date_at, updated_date_at, question_id, text, is_correct)
SELECT gen_random_uuid(), NOW() + INTERVAL '1 second', NOW(), q.id, v.text, TRUE
FROM questions q
CROSS JOIN (VALUES ('Marechal Deodoro'), ('Deodoro'), ('Marechal Deodoro da Fonseca')) AS v(text)
WHERE q.statement IN ('Quem liderou a Proclamação da República?', 'Quem liderou o movimento de 1889?')
  AND q.type = 'FILL_IN_THE_BLANK'
  AND NOT EXISTS (SELECT 1 FROM answers a WHERE a.question_id = q.id AND a.text = v.text);


-- =====================================================================
-- 4. QUESTÕES REESCRITAS (enunciado + alternativas)
-- =====================================================================

-- 4.1 Dom Pedro: de "o que decidiu" para "por que as elites apoiaram"
UPDATE answers SET updated_date_at = NOW(), text = 'Temiam perder a autonomia conquistada desde 1808'
WHERE text = 'Ficar no Brasil contra ordens de Portugal'
  AND question_id IN (SELECT id FROM questions WHERE statement = 'O que Dom Pedro decidiu fazer nesse momento?');
UPDATE answers SET updated_date_at = NOW(), text = 'Queriam a volta de Dom João VI'
WHERE text = 'Voltar para Portugal imediatamente'
  AND question_id IN (SELECT id FROM questions WHERE statement = 'O que Dom Pedro decidiu fazer nesse momento?');
UPDATE answers SET updated_date_at = NOW(), text = 'Desejavam proclamar a República'
WHERE text = 'Abandonar o governo'
  AND question_id IN (SELECT id FROM questions WHERE statement = 'O que Dom Pedro decidiu fazer nesse momento?');
UPDATE questions SET updated_date_at = NOW(),
    statement = 'Por que as elites brasileiras apoiaram a permanência de Dom Pedro?'
WHERE statement = 'O que Dom Pedro decidiu fazer nesse momento?';
INSERT INTO answers (id, created_date_at, updated_date_at, question_id, text, is_correct)
SELECT gen_random_uuid(), NOW(), NOW(), q.id, 'Queriam unir o Brasil à Espanha', FALSE
FROM questions q
WHERE q.statement = 'Por que as elites brasileiras apoiaram a permanência de Dom Pedro?'
  AND NOT EXISTS (SELECT 1 FROM answers a WHERE a.question_id = q.id AND a.text = 'Queriam unir o Brasil à Espanha');

-- 4.2 Novo regime: chefe de Estado na República
UPDATE answers SET updated_date_at = NOW(), text = 'Um presidente'
WHERE text = 'Mudança para sistema republicano'
  AND question_id IN (SELECT id FROM questions WHERE statement = 'Qual mudança ocorreu com o novo regime?');
UPDATE answers SET updated_date_at = NOW(), text = 'Um rei eleito'
WHERE text = 'Retorno da monarquia'
  AND question_id IN (SELECT id FROM questions WHERE statement = 'Qual mudança ocorreu com o novo regime?');
UPDATE answers SET updated_date_at = NOW(), text = 'O Senado'
WHERE text = 'Fim do governo'
  AND question_id IN (SELECT id FROM questions WHERE statement = 'Qual mudança ocorreu com o novo regime?');
UPDATE questions SET updated_date_at = NOW(),
    statement = 'Com a República, o que substituiu o imperador como chefe de Estado?'
WHERE statement = 'Qual mudança ocorreu com o novo regime?';
INSERT INTO answers (id, created_date_at, updated_date_at, question_id, text, is_correct)
SELECT gen_random_uuid(), NOW(), NOW(), q.id, 'Um primeiro-ministro nomeado pela Igreja', FALSE
FROM questions q
WHERE q.statement = 'Com a República, o que substituiu o imperador como chefe de Estado?'
  AND NOT EXISTS (SELECT 1 FROM answers a WHERE a.question_id = q.id AND a.text = 'Um primeiro-ministro nomeado pela Igreja');


-- =====================================================================
-- 5. DISTRATORES IMPLAUSÍVEIS
-- =====================================================================

-- 5.1 Início da República
UPDATE answers SET updated_date_at = NOW(), text = 'Voto feminino'
WHERE text = 'Fim da política'
  AND question_id IN (SELECT id FROM questions WHERE statement = 'Qual característica marcou o início da República no Brasil?');
UPDATE answers SET updated_date_at = NOW(), text = 'Voto de todos os adultos'
WHERE text = 'Fim das leis'
  AND question_id IN (SELECT id FROM questions WHERE statement = 'Qual característica marcou o início da República no Brasil?');
INSERT INTO answers (id, created_date_at, updated_date_at, question_id, text, is_correct)
SELECT gen_random_uuid(), NOW(), NOW(), q.id, 'União entre Igreja e Estado', FALSE
FROM questions q
WHERE q.statement = 'Qual característica marcou o início da República no Brasil?'
  AND NOT EXISTS (SELECT 1 FROM answers a WHERE a.question_id = q.id AND a.text = 'União entre Igreja e Estado');

-- 5.2 Desgaste da monarquia
UPDATE answers SET updated_date_at = NOW(), text = 'A derrota do Brasil na Guerra do Paraguai'
WHERE text = 'Fim da internet'
  AND question_id IN (SELECT id FROM questions WHERE statement = 'Qual evento contribuiu para o desgaste da monarquia?');

-- 5.3 Economia holandesa
UPDATE answers SET updated_date_at = NOW(), text = 'Mineração de ouro'
WHERE text = 'Indústria automobilística'
  AND question_id IN (SELECT id FROM questions WHERE statement = 'Qual atividade econômica foi mantida pelos holandeses?');
UPDATE answers SET updated_date_at = NOW(), text = 'Extração de pau-brasil como atividade principal'
WHERE text = 'Produção de petróleo'
  AND question_id IN (SELECT id FROM questions WHERE statement = 'Qual atividade econômica foi mantida pelos holandeses?');


-- =====================================================================
-- 6. VERDADEIRO/FALSO: exercícios das Invasões Holandesas tinham todas
--    as respostas "Verdadeiro". Duas passam a ser falsas.
-- =====================================================================

UPDATE answers SET updated_date_at = NOW(), is_correct = (text = 'Falso')
WHERE question_id IN (SELECT id FROM questions WHERE statement = 'A expulsão dos holandeses fortaleceu o controle português no Brasil.');
UPDATE questions SET updated_date_at = NOW(),
    statement = 'A expulsão dos holandeses aconteceu sem participação de indígenas e negros.'
WHERE statement = 'A expulsão dos holandeses fortaleceu o controle português no Brasil.';

UPDATE answers SET updated_date_at = NOW(), is_correct = (text = 'Falso')
WHERE question_id IN (SELECT id FROM questions WHERE statement = 'Durante o domínio holandês, houve investimentos urbanos em Recife.');
UPDATE questions SET updated_date_at = NOW(),
    statement = 'Durante o domínio holandês, Recife não recebeu nenhum investimento urbano.'
WHERE statement = 'Durante o domínio holandês, houve investimentos urbanos em Recife.';
