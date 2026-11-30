-- =====================================================================
-- V46: questões de arrastar blocos em todos os eventos da linha do tempo padrão
--  * ORDER: o aluno arrasta os blocos até ficarem na ordem certa;
--  * DRAG_BLANKS: o aluno arrasta blocos de palavras para as lacunas (___).
-- Duas por evento (uma de cada tipo), no exercício de fixação da unidade que
-- ensina aquele assunto. Tudo o que é cobrado está no texto das páginas.
--
-- Só altera a linha do tempo padrão; rodar de novo não duplica nada.
-- =====================================================================

CREATE TEMP TABLE v46_q (evento TEXT, unidade TEXT, tipo TEXT, statement TEXT, hint TEXT, explanation TEXT);
CREATE TEMP TABLE v46_a (statement TEXT, texto TEXT, correta BOOLEAN, posicao INT);

INSERT INTO v46_q (evento, unidade, tipo, statement, hint, explanation) VALUES
-- 1. Chegada dos Portugueses
('Chegada dos Portugueses', 'As Grandes Navegações', 'ORDER',
 'Ponha em ordem os nomes que a nova terra recebeu, do primeiro ao último.',
 'O último nome vem de uma árvore do litoral.',
 'Primeiro foi Ilha de Vera Cruz, depois Terra de Santa Cruz e, por fim, Brasil, por causa do pau-brasil.'),
('Chegada dos Portugueses', 'A Jornada até o Brasil', 'DRAG_BLANKS',
 'Para navegar mais rápido e com segurança, a frota fez a ___: afastou-se da costa africana para aproveitar os ___ e as correntes. Para se orientar, usava a bússola e o ___.',
 'Lembre dos instrumentos de navegação e da estratégia que não seguia em linha reta.',
 'A volta do mar aproveitava os ventos e as correntes marítimas. A bússola e o astrolábio ajudavam a saber a direção e a localização.'),

-- 2. Capitanias Hereditárias
('Capitanias Hereditárias', 'Resultados do Sistema', 'ORDER',
 'Ponha os acontecimentos em ordem, do mais antigo ao mais recente.',
 'O tratado com a Espanha é o mais antigo; quem acabou com as capitanias foi o Marquês de Pombal.',
 'Tratado de Tordesilhas (1494), divisão em capitanias (1534), criação do Governo-Geral (1549) e fim das capitanias pelo Marquês de Pombal (1759).'),
('Capitanias Hereditárias', 'Como Funcionavam as Capitanias', 'DRAG_BLANKS',
 'Os donatários podiam distribuir terras menores chamadas ___. As regras sobre impostos, direitos e deveres ficavam no ___, e o direito de administrar a capitania vinha na ___.',
 'Pense nos documentos oficiais que regulavam o sistema.',
 'As sesmarias eram terras menores distribuídas pelos donatários. O foral trazia as regras, e a carta de doação dava o direito de administrar.'),

-- 3. Invasões Holandesas
('Invasões Holandesas', 'Consequências das Invasões', 'ORDER',
 'Ponha em ordem como terminou o domínio holandês no Nordeste.',
 'Tudo começa com a saída de Nassau e termina com a expulsão.',
 'Nassau saiu em 1644, a Companhia passou a cobrar as dívidas, começou a Insurreição Pernambucana (1645), vieram as Batalhas dos Guararapes (1648 e 1649) e os holandeses foram expulsos em 1654.'),
('Invasões Holandesas', 'Os Holandeses no Nordeste', 'DRAG_BLANKS',
 'No governo de ___, Recife ganhou pontes e ruas planejadas. O pintor Albert ___ retratou paisagens e pessoas, e em Recife foi fundada a primeira ___ das Américas.',
 'Lembre do governador holandês e dos artistas que ele trouxe.',
 'Maurício de Nassau governou de 1637 a 1644. Frans Post e Albert Eckhout pintaram o Brasil daquela época, e a sinagoga Kahal Zur Israel foi a primeira das Américas.'),

-- 4. Mineração e Inconfidência Mineira
('Mineração e Inconfidência Mineira', 'A Inconfidência Mineira', 'ORDER',
 'Ponha em ordem o que aconteceu com a Inconfidência Mineira.',
 'A revolta não chegou a acontecer porque alguém denunciou o plano.',
 'O governo anunciou a derrama, Joaquim Silvério dos Reis denunciou o plano, os inconfidentes foram presos, a maioria foi exilada na África e Tiradentes foi enforcado em 1792.'),
('Mineração e Inconfidência Mineira', 'A Sociedade do Ouro', 'DRAG_BLANKS',
 'O ___ era a parte do ouro que pertencia ao rei: 20%. Nas ___, o ouro em pó virava barras, e a ___ era a cobrança atrasada feita à força.',
 'São os três mecanismos de controle da Coroa sobre o ouro.',
 'O quinto (20%), as Casas de Fundição e a derrama eram as formas de a Coroa garantir a sua parte do ouro.'),

-- 5. Chegada da Família Real
('Chegada da Família Real', 'A Corte no Brasil', 'ORDER',
 'Ponha em ordem como a família real veio parar no Rio de Janeiro.',
 'Tudo começou com uma decisão de Napoleão contra a Inglaterra.',
 'Napoleão criou o Bloqueio Continental, Portugal não aderiu e foi ameaçado de invasão, a Corte partiu de Lisboa em 1807, desembarcou em Salvador em janeiro de 1808 e se instalou no Rio em março.'),
('Chegada da Família Real', 'Transformações no Brasil', 'DRAG_BLANKS',
 'Em 1808, Dom João decretou a ___ às nações amigas, o que acabou com o ___. No mesmo ano foram criados o ___ e a Imprensa Régia.',
 'O Brasil passou a poder comerciar com outros países, não só com Portugal.',
 'A abertura dos portos acabou com o pacto colonial, que obrigava o Brasil a negociar só com Portugal. O Banco do Brasil e a Imprensa Régia são de 1808.'),

-- 6. Independência do Brasil
('Independência do Brasil', 'Os Conflitos e Decisões', 'ORDER',
 'Ponha em ordem os acontecimentos da independência, do mais antigo ao mais recente.',
 'Dom Pedro só pôde ficar no Brasil porque o pai voltou para Portugal.',
 'Dom João VI voltou a Portugal (1821), veio o Dia do Fico (janeiro de 1822), o Grito do Ipiranga (setembro de 1822), a vitória na Bahia (julho de 1823) e o reconhecimento por Portugal (1825).'),
('Independência do Brasil', 'O Brasil Independente', 'DRAG_BLANKS',
 'Em 1824, Dom Pedro I ___ a primeira Constituição, que criou o Poder ___, exclusivo do imperador. No mesmo ano, a Confederação do ___ se revoltou no Nordeste.',
 'Outorgar é impor, sem votação.',
 'A Constituição de 1824 foi outorgada e criou o Poder Moderador. A Confederação do Equador, em 1824, foi contra o governo centralizado de Dom Pedro I.'),

-- 7. Abolição da Escravidão
('Abolição da Escravidão', 'Pressões pela Abolição', 'ORDER',
 'Ponha as leis em ordem, da mais antiga à mais recente.',
 'Primeiro acabou o tráfico; a escravidão inteira só terminou em 1888.',
 'Lei Eusébio de Queirós (1850), Lei do Ventre Livre (1871), Lei dos Sexagenários (1885) e Lei Áurea (1888).'),
('Abolição da Escravidão', 'A Luta pela Liberdade', 'DRAG_BLANKS',
 'Quem fugia da escravidão formava comunidades chamadas ___. A mais famosa, Palmares, teve como líderes ___ e Dandara. Luiz Gama, que foi escravizado, tornou-se ___ e libertou centenas de pessoas na Justiça.',
 'Lembre das formas de resistência e dos abolicionistas negros.',
 'Os quilombos eram comunidades de pessoas que fugiam da escravidão. Zumbi e Dandara lideraram Palmares, e Luiz Gama usou a advocacia para libertar pessoas.'),

-- 8. Proclamação da República
('Proclamação da República', 'O Novo Regime', 'ORDER',
 'Ponha os acontecimentos em ordem, do mais antigo ao mais recente.',
 'A guerra fortaleceu o Exército, que depois ajudou a derrubar a monarquia.',
 'Guerra do Paraguai (1864-1870), Questão Religiosa (1872-1875), Lei Áurea (1888), Proclamação da República (1889) e primeira Constituição da República (1891).'),
('Proclamação da República', 'O Movimento Republicano', 'DRAG_BLANKS',
 'Em 15 de novembro de 1889, o marechal ___ proclamou a República. Dom Pedro II foi enviado para o ___ na Europa, e o imperador foi substituído por um ___.',
 'Pense em quem liderou o movimento e no que mudou no comando do país.',
 'Deodoro da Fonseca liderou a Proclamação, a família imperial foi para o exílio e o país passou a ter um presidente.');

INSERT INTO v46_a (statement, texto, correta, posicao) VALUES
-- 1
('Ponha em ordem os nomes que a nova terra recebeu, do primeiro ao último.', 'Ilha de Vera Cruz', TRUE, 1),
('Ponha em ordem os nomes que a nova terra recebeu, do primeiro ao último.', 'Terra de Santa Cruz', TRUE, 2),
('Ponha em ordem os nomes que a nova terra recebeu, do primeiro ao último.', 'Brasil', TRUE, 3),
('Para navegar mais rápido e com segurança, a frota fez a ___: afastou-se da costa africana para aproveitar os ___ e as correntes. Para se orientar, usava a bússola e o ___.', 'volta do mar', TRUE, 1),
('Para navegar mais rápido e com segurança, a frota fez a ___: afastou-se da costa africana para aproveitar os ___ e as correntes. Para se orientar, usava a bússola e o ___.', 'ventos', TRUE, 2),
('Para navegar mais rápido e com segurança, a frota fez a ___: afastou-se da costa africana para aproveitar os ___ e as correntes. Para se orientar, usava a bússola e o ___.', 'astrolábio', TRUE, 3),
('Para navegar mais rápido e com segurança, a frota fez a ___: afastou-se da costa africana para aproveitar os ___ e as correntes. Para se orientar, usava a bússola e o ___.', 'remos', FALSE, NULL),
('Para navegar mais rápido e com segurança, a frota fez a ___: afastou-se da costa africana para aproveitar os ___ e as correntes. Para se orientar, usava a bússola e o ___.', 'pau-brasil', FALSE, NULL),
-- 2
('Ponha os acontecimentos em ordem, do mais antigo ao mais recente.', 'Tratado de Tordesilhas divide as terras entre Portugal e Espanha', TRUE, 1),
('Ponha os acontecimentos em ordem, do mais antigo ao mais recente.', 'O território é dividido em capitanias hereditárias', TRUE, 2),
('Ponha os acontecimentos em ordem, do mais antigo ao mais recente.', 'É criado o Governo-Geral, com Tomé de Sousa', TRUE, 3),
('Ponha os acontecimentos em ordem, do mais antigo ao mais recente.', 'O Marquês de Pombal extingue as capitanias', TRUE, 4),
('Os donatários podiam distribuir terras menores chamadas ___. As regras sobre impostos, direitos e deveres ficavam no ___, e o direito de administrar a capitania vinha na ___.', 'sesmarias', TRUE, 1),
('Os donatários podiam distribuir terras menores chamadas ___. As regras sobre impostos, direitos e deveres ficavam no ___, e o direito de administrar a capitania vinha na ___.', 'foral', TRUE, 2),
('Os donatários podiam distribuir terras menores chamadas ___. As regras sobre impostos, direitos e deveres ficavam no ___, e o direito de administrar a capitania vinha na ___.', 'carta de doação', TRUE, 3),
('Os donatários podiam distribuir terras menores chamadas ___. As regras sobre impostos, direitos e deveres ficavam no ___, e o direito de administrar a capitania vinha na ___.', 'engenhos', FALSE, NULL),
('Os donatários podiam distribuir terras menores chamadas ___. As regras sobre impostos, direitos e deveres ficavam no ___, e o direito de administrar a capitania vinha na ___.', 'Tratado de Tordesilhas', FALSE, NULL),
-- 3
('Ponha em ordem como terminou o domínio holandês no Nordeste.', 'Maurício de Nassau deixa o Brasil', TRUE, 1),
('Ponha em ordem como terminou o domínio holandês no Nordeste.', 'A Companhia passa a cobrar as dívidas com rigor', TRUE, 2),
('Ponha em ordem como terminou o domínio holandês no Nordeste.', 'Começa a Insurreição Pernambucana', TRUE, 3),
('Ponha em ordem como terminou o domínio holandês no Nordeste.', 'Vitórias nas Batalhas dos Guararapes', TRUE, 4),
('Ponha em ordem como terminou o domínio holandês no Nordeste.', 'Os holandeses são expulsos', TRUE, 5),
('No governo de ___, Recife ganhou pontes e ruas planejadas. O pintor Albert ___ retratou paisagens e pessoas, e em Recife foi fundada a primeira ___ das Américas.', 'Maurício de Nassau', TRUE, 1),
('No governo de ___, Recife ganhou pontes e ruas planejadas. O pintor Albert ___ retratou paisagens e pessoas, e em Recife foi fundada a primeira ___ das Américas.', 'Eckhout', TRUE, 2),
('No governo de ___, Recife ganhou pontes e ruas planejadas. O pintor Albert ___ retratou paisagens e pessoas, e em Recife foi fundada a primeira ___ das Américas.', 'sinagoga', TRUE, 3),
('No governo de ___, Recife ganhou pontes e ruas planejadas. O pintor Albert ___ retratou paisagens e pessoas, e em Recife foi fundada a primeira ___ das Américas.', 'Calabar', FALSE, NULL),
('No governo de ___, Recife ganhou pontes e ruas planejadas. O pintor Albert ___ retratou paisagens e pessoas, e em Recife foi fundada a primeira ___ das Américas.', 'universidade', FALSE, NULL),
-- 4
('Ponha em ordem o que aconteceu com a Inconfidência Mineira.', 'O governo anuncia uma nova derrama', TRUE, 1),
('Ponha em ordem o que aconteceu com a Inconfidência Mineira.', 'Joaquim Silvério dos Reis denuncia o plano', TRUE, 2),
('Ponha em ordem o que aconteceu com a Inconfidência Mineira.', 'Os inconfidentes são presos', TRUE, 3),
('Ponha em ordem o que aconteceu com a Inconfidência Mineira.', 'A maioria é condenada ao exílio na África', TRUE, 4),
('Ponha em ordem o que aconteceu com a Inconfidência Mineira.', 'Tiradentes é enforcado no Rio de Janeiro', TRUE, 5),
('O ___ era a parte do ouro que pertencia ao rei: 20%. Nas ___, o ouro em pó virava barras, e a ___ era a cobrança atrasada feita à força.', 'quinto', TRUE, 1),
('O ___ era a parte do ouro que pertencia ao rei: 20%. Nas ___, o ouro em pó virava barras, e a ___ era a cobrança atrasada feita à força.', 'Casas de Fundição', TRUE, 2),
('O ___ era a parte do ouro que pertencia ao rei: 20%. Nas ___, o ouro em pó virava barras, e a ___ era a cobrança atrasada feita à força.', 'derrama', TRUE, 3),
('O ___ era a parte do ouro que pertencia ao rei: 20%. Nas ___, o ouro em pó virava barras, e a ___ era a cobrança atrasada feita à força.', 'alforria', FALSE, NULL),
('O ___ era a parte do ouro que pertencia ao rei: 20%. Nas ___, o ouro em pó virava barras, e a ___ era a cobrança atrasada feita à força.', 'sesmaria', FALSE, NULL),
-- 5
('Ponha em ordem como a família real veio parar no Rio de Janeiro.', 'Napoleão cria o Bloqueio Continental', TRUE, 1),
('Ponha em ordem como a família real veio parar no Rio de Janeiro.', 'Portugal não adere ao bloqueio e é ameaçado de invasão', TRUE, 2),
('Ponha em ordem como a família real veio parar no Rio de Janeiro.', 'A Corte parte de Lisboa rumo ao Brasil', TRUE, 3),
('Ponha em ordem como a família real veio parar no Rio de Janeiro.', 'A família real desembarca em Salvador', TRUE, 4),
('Ponha em ordem como a família real veio parar no Rio de Janeiro.', 'A Corte se instala no Rio de Janeiro', TRUE, 5),
('Em 1808, Dom João decretou a ___ às nações amigas, o que acabou com o ___. No mesmo ano foram criados o ___ e a Imprensa Régia.', 'abertura dos portos', TRUE, 1),
('Em 1808, Dom João decretou a ___ às nações amigas, o que acabou com o ___. No mesmo ano foram criados o ___ e a Imprensa Régia.', 'pacto colonial', TRUE, 2),
('Em 1808, Dom João decretou a ___ às nações amigas, o que acabou com o ___. No mesmo ano foram criados o ___ e a Imprensa Régia.', 'Banco do Brasil', TRUE, 3),
('Em 1808, Dom João decretou a ___ às nações amigas, o que acabou com o ___. No mesmo ano foram criados o ___ e a Imprensa Régia.', 'Bloqueio Continental', FALSE, NULL),
('Em 1808, Dom João decretou a ___ às nações amigas, o que acabou com o ___. No mesmo ano foram criados o ___ e a Imprensa Régia.', 'Poder Moderador', FALSE, NULL),
-- 6
('Ponha em ordem os acontecimentos da independência, do mais antigo ao mais recente.', 'Dom João VI volta a Portugal', TRUE, 1),
('Ponha em ordem os acontecimentos da independência, do mais antigo ao mais recente.', 'Dia do Fico', TRUE, 2),
('Ponha em ordem os acontecimentos da independência, do mais antigo ao mais recente.', 'Grito do Ipiranga', TRUE, 3),
('Ponha em ordem os acontecimentos da independência, do mais antigo ao mais recente.', 'A independência se completa na Bahia', TRUE, 4),
('Ponha em ordem os acontecimentos da independência, do mais antigo ao mais recente.', 'Portugal reconhece a independência', TRUE, 5),
('Em 1824, Dom Pedro I ___ a primeira Constituição, que criou o Poder ___, exclusivo do imperador. No mesmo ano, a Confederação do ___ se revoltou no Nordeste.', 'outorgou', TRUE, 1),
('Em 1824, Dom Pedro I ___ a primeira Constituição, que criou o Poder ___, exclusivo do imperador. No mesmo ano, a Confederação do ___ se revoltou no Nordeste.', 'Moderador', TRUE, 2),
('Em 1824, Dom Pedro I ___ a primeira Constituição, que criou o Poder ___, exclusivo do imperador. No mesmo ano, a Confederação do ___ se revoltou no Nordeste.', 'Equador', TRUE, 3),
('Em 1824, Dom Pedro I ___ a primeira Constituição, que criou o Poder ___, exclusivo do imperador. No mesmo ano, a Confederação do ___ se revoltou no Nordeste.', 'votou', FALSE, NULL),
('Em 1824, Dom Pedro I ___ a primeira Constituição, que criou o Poder ___, exclusivo do imperador. No mesmo ano, a Confederação do ___ se revoltou no Nordeste.', 'Ipiranga', FALSE, NULL),
-- 7
('Ponha as leis em ordem, da mais antiga à mais recente.', 'Lei Eusébio de Queirós', TRUE, 1),
('Ponha as leis em ordem, da mais antiga à mais recente.', 'Lei do Ventre Livre', TRUE, 2),
('Ponha as leis em ordem, da mais antiga à mais recente.', 'Lei dos Sexagenários', TRUE, 3),
('Ponha as leis em ordem, da mais antiga à mais recente.', 'Lei Áurea', TRUE, 4),
('Quem fugia da escravidão formava comunidades chamadas ___. A mais famosa, Palmares, teve como líderes ___ e Dandara. Luiz Gama, que foi escravizado, tornou-se ___ e libertou centenas de pessoas na Justiça.', 'quilombos', TRUE, 1),
('Quem fugia da escravidão formava comunidades chamadas ___. A mais famosa, Palmares, teve como líderes ___ e Dandara. Luiz Gama, que foi escravizado, tornou-se ___ e libertou centenas de pessoas na Justiça.', 'Zumbi', TRUE, 2),
('Quem fugia da escravidão formava comunidades chamadas ___. A mais famosa, Palmares, teve como líderes ___ e Dandara. Luiz Gama, que foi escravizado, tornou-se ___ e libertou centenas de pessoas na Justiça.', 'advogado', TRUE, 3),
('Quem fugia da escravidão formava comunidades chamadas ___. A mais famosa, Palmares, teve como líderes ___ e Dandara. Luiz Gama, que foi escravizado, tornou-se ___ e libertou centenas de pessoas na Justiça.', 'irmandades', FALSE, NULL),
('Quem fugia da escravidão formava comunidades chamadas ___. A mais famosa, Palmares, teve como líderes ___ e Dandara. Luiz Gama, que foi escravizado, tornou-se ___ e libertou centenas de pessoas na Justiça.', 'jangadeiro', FALSE, NULL),
-- 8
('Ponha os acontecimentos em ordem, do mais antigo ao mais recente.', 'O Brasil luta na Guerra do Paraguai', TRUE, 1),
('Ponha os acontecimentos em ordem, do mais antigo ao mais recente.', 'Questão Religiosa: conflito com a Igreja', TRUE, 2),
('Ponha os acontecimentos em ordem, do mais antigo ao mais recente.', 'A Lei Áurea acaba com a escravidão', TRUE, 3),
('Ponha os acontecimentos em ordem, do mais antigo ao mais recente.', 'Deodoro da Fonseca proclama a República', TRUE, 4),
('Ponha os acontecimentos em ordem, do mais antigo ao mais recente.', 'É aprovada a primeira Constituição da República', TRUE, 5),
('Em 15 de novembro de 1889, o marechal ___ proclamou a República. Dom Pedro II foi enviado para o ___ na Europa, e o imperador foi substituído por um ___.', 'Deodoro da Fonseca', TRUE, 1),
('Em 15 de novembro de 1889, o marechal ___ proclamou a República. Dom Pedro II foi enviado para o ___ na Europa, e o imperador foi substituído por um ___.', 'exílio', TRUE, 2),
('Em 15 de novembro de 1889, o marechal ___ proclamou a República. Dom Pedro II foi enviado para o ___ na Europa, e o imperador foi substituído por um ___.', 'presidente', TRUE, 3),
('Em 15 de novembro de 1889, o marechal ___ proclamou a República. Dom Pedro II foi enviado para o ___ na Europa, e o imperador foi substituído por um ___.', 'Benjamin Constant', FALSE, NULL),
('Em 15 de novembro de 1889, o marechal ___ proclamou a República. Dom Pedro II foi enviado para o ___ na Europa, e o imperador foi substituído por um ___.', 'governador', FALSE, NULL);

-- Questões: no exercício de fixação da unidade (só se ainda não estiver lá).
INSERT INTO questions (id, created_date_at, updated_date_at, activity_id, statement, type, hint, explanation)
SELECT gen_random_uuid(), NOW(), NOW(), a.id, v.statement, v.tipo, v.hint, v.explanation
FROM v46_q v
JOIN history_events e ON e.name = v.evento
JOIN timelines t ON t.id = e.timeline_id AND t.is_default = TRUE
JOIN units u ON u.history_event_id = e.id AND u.title = v.unidade
JOIN activities a ON a.unit_id = u.id AND a.type = 'FIXATION'
WHERE NOT EXISTS (
    SELECT 1 FROM questions q WHERE q.activity_id = a.id AND q.statement = v.statement
);

-- Blocos de cada questão (só para as questões novas, ainda sem respostas).
-- A ordem "Ponha os acontecimentos em ordem..." aparece em dois eventos: liga pelo evento também.
INSERT INTO answers (id, created_date_at, updated_date_at, question_id, text, is_correct, position)
SELECT gen_random_uuid(), NOW(), NOW(), q.id, va.texto, va.correta, va.posicao
FROM v46_q v
JOIN history_events e ON e.name = v.evento
JOIN timelines t ON t.id = e.timeline_id AND t.is_default = TRUE
JOIN units u ON u.history_event_id = e.id AND u.title = v.unidade
JOIN activities a ON a.unit_id = u.id AND a.type = 'FIXATION'
JOIN questions q ON q.activity_id = a.id AND q.statement = v.statement AND q.type = v.tipo
JOIN v46_a va ON va.statement = v.statement
WHERE NOT EXISTS (SELECT 1 FROM answers x WHERE x.question_id = q.id)
  AND (
      -- a mesma frase de ordem existe em Capitanias e na República: cada uma com os seus blocos
      v.statement <> 'Ponha os acontecimentos em ordem, do mais antigo ao mais recente.'
      OR (v.evento = 'Capitanias Hereditárias' AND va.texto IN (
            'Tratado de Tordesilhas divide as terras entre Portugal e Espanha',
            'O território é dividido em capitanias hereditárias',
            'É criado o Governo-Geral, com Tomé de Sousa',
            'O Marquês de Pombal extingue as capitanias'))
      OR (v.evento = 'Proclamação da República' AND va.texto IN (
            'O Brasil luta na Guerra do Paraguai',
            'Questão Religiosa: conflito com a Igreja',
            'A Lei Áurea acaba com a escravidão',
            'Deodoro da Fonseca proclama a República',
            'É aprovada a primeira Constituição da República'))
  );

DROP TABLE v46_q;
DROP TABLE v46_a;
