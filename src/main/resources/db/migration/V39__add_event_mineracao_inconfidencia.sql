-- =====================================================================
-- V39: evento novo "Mineração e Inconfidência Mineira" (1693-1792).
-- Preenche a lacuna da linha do tempo entre 1654 e 1808 (P21).
-- Segue o formato dos outros eventos: 3 unidades com 4 páginas,
-- "Para lembrar" em cada página, exercícios de fixação por unidade
-- (4 alternativas, dica e explicação) e avaliação final (nota mínima 70%).
-- Africanos e indígenas aparecem como sujeitos (P24) e o evento já vem
-- ligado às habilidades da BNCC (P25).
-- Só roda se o evento ainda não existir na linha do tempo padrão.
-- =====================================================================

-- Cria uma questão com suas alternativas. Para TRUE_FALSE, "correta" é
-- 'Verdadeiro' ou 'Falso'. Para FILL_IN_THE_BLANK, "e1" é outra grafia aceita.
CREATE FUNCTION pg_temp.v39_questao(
    atividade UUID, ordem INT, tipo TEXT, enunciado TEXT, dica TEXT, explicacao TEXT,
    correta TEXT, e1 TEXT DEFAULT NULL, e2 TEXT DEFAULT NULL, e3 TEXT DEFAULT NULL
) RETURNS VOID AS $fn$
DECLARE
    q UUID := gen_random_uuid();
    base TIMESTAMP := NOW() + (ordem * INTERVAL '1 minute');
BEGIN
    INSERT INTO questions (id, created_date_at, updated_date_at, activity_id, statement, type, hint, explanation)
    VALUES (q, base, base, atividade, enunciado, tipo, dica, explicacao);

    IF tipo = 'TRUE_FALSE' THEN
        INSERT INTO answers (id, created_date_at, updated_date_at, question_id, text, is_correct) VALUES
            (gen_random_uuid(), base, base, q, 'Verdadeiro', correta = 'Verdadeiro'),
            (gen_random_uuid(), base + INTERVAL '1 second', base, q, 'Falso', correta = 'Falso');
    ELSIF tipo = 'FILL_IN_THE_BLANK' THEN
        INSERT INTO answers (id, created_date_at, updated_date_at, question_id, text, is_correct)
            VALUES (gen_random_uuid(), base, base, q, correta, TRUE);
        IF e1 IS NOT NULL THEN
            INSERT INTO answers (id, created_date_at, updated_date_at, question_id, text, is_correct)
                VALUES (gen_random_uuid(), base + INTERVAL '1 second', base, q, e1, TRUE);
        END IF;
    ELSE
        INSERT INTO answers (id, created_date_at, updated_date_at, question_id, text, is_correct) VALUES
            (gen_random_uuid(), base, base, q, correta, TRUE),
            (gen_random_uuid(), base + INTERVAL '1 second', base, q, e1, FALSE),
            (gen_random_uuid(), base + INTERVAL '2 second', base, q, e2, FALSE),
            (gen_random_uuid(), base + INTERVAL '3 second', base, q, e3, FALSE);
    END IF;
END;
$fn$ LANGUAGE plpgsql;

DO $mig$
DECLARE
    tl UUID;
    ev UUID := gen_random_uuid();
    u1 UUID := gen_random_uuid();
    u2 UUID := gen_random_uuid();
    u3 UUID := gen_random_uuid();
    a1 UUID := gen_random_uuid();
    a2 UUID := gen_random_uuid();
    a3 UUID := gen_random_uuid();
    av UUID := gen_random_uuid();
BEGIN
    SELECT id INTO tl FROM timelines WHERE is_default = TRUE LIMIT 1;
    IF tl IS NULL OR EXISTS (SELECT 1 FROM history_events WHERE timeline_id = tl AND name = 'Mineração e Inconfidência Mineira') THEN
        RETURN;
    END IF;

    -- -----------------------------------------------------------------
    -- Evento
    -- -----------------------------------------------------------------
    INSERT INTO history_events (id, created_date_at, updated_date_at, timeline_id, name, description,
                                start_year, end_year, period_description, event_type, intro_text, image_url, bncc_skills)
    VALUES (ev, NOW(), NOW(), tl,
        'Mineração e Inconfidência Mineira',
        'A descoberta do ouro em Minas Gerais, a sociedade mineradora e a Inconfidência Mineira.',
        '1693-01-01', '1792-12-31',
        'Brasil Colonial',
        'Economia e Revolta',
        'O ouro levou milhares de pessoas ao interior da colônia, mudou a economia e inspirou uma das primeiras revoltas contra o domínio português.',
        NULL,
        'EF07HI11 — Analisar a formação histórico-geográfica do território da América portuguesa por meio de mapas históricos.
EF07HI12 — Identificar a distribuição territorial da população brasileira em diferentes épocas, considerando a diversidade étnico-racial e étnico-cultural.
EF07HI16 — Analisar os mecanismos e as dinâmicas do comércio de escravizados, identificando os agentes do tráfico e as regiões africanas de procedência.
EF08HI05 — Explicar os movimentos e as rebeliões da América portuguesa, articulando temas locais com processos da Europa e das Américas.');

    INSERT INTO units (id, created_date_at, updated_date_at, history_event_id, title, description, order_index) VALUES
        (u1, NOW(), NOW(), ev, 'A Descoberta do Ouro', 'Compreender como a descoberta do ouro levou à ocupação do interior e quem fez o trabalho nas minas.', 1),
        (u2, NOW(), NOW(), ev, 'A Sociedade do Ouro', 'Conhecer as vilas mineiras, o controle da Coroa sobre o ouro e a arte barroca.', 2),
        (u3, NOW(), NOW(), ev, 'A Inconfidência Mineira', 'Analisar a crise do ouro, a Inconfidência Mineira e seu legado.', 3);

    -- -----------------------------------------------------------------
    -- Unidade 1: A Descoberta do Ouro
    -- -----------------------------------------------------------------
    INSERT INTO unit_contents (id, created_date_at, updated_date_at, unit_id, title, content, image_url, hint, page_order, layout) VALUES
    (gen_random_uuid(), NOW(), NOW(), u1, 'O ouro nas Minas Gerais',
$t$No fim do século XVII, entre ==1693 e 1695==, bandeirantes paulistas encontraram ==ouro== no interior da colônia, na região que passou a se chamar **Minas Gerais**.

O que veio depois:
- uma ==corrida do ouro==: milhares de pessoas foram para a região, vindas de outras capitanias e de Portugal;
- a fundação de **arraiais** e **vilas** perto das minas;
- a ocupação do **interior**, até então pouco explorado pelos colonos.

> 💡 **Curiosidade:** o ouro apareceu num momento difícil para a colônia: o açúcar do Nordeste perdia espaço para a concorrência do Caribe, como você viu nas Invasões Holandesas.$t$,
     NULL, '**Para lembrar:** o ouro foi encontrado em ==Minas Gerais no fim do século XVII== e provocou uma corrida para o interior.', 1, 'TEXT_LEFT'),
    (gen_random_uuid(), NOW(), NOW(), u1, 'Bandeirantes e povos indígenas',
$t$Os ==bandeirantes== eram expedições que saíam principalmente de **São Paulo** em direção ao interior.

O que buscavam:
- **metais e pedras preciosas**;
- **capturar e escravizar indígenas** para vender como mão de obra.

As bandeiras ampliaram o território português para além da linha do **Tratado de Tordesilhas**.

> ⚠️ **Importante:** para os povos indígenas, as bandeiras significaram ==violência, escravização e perda de terras==. Muitos resistiram, enfrentando as expedições ou se deslocando para regiões mais distantes.$t$,
     NULL, '**Para lembrar:** os bandeirantes ==ampliaram o território== português, mas atacaram e escravizaram povos indígenas.', 2, 'TEXT_LEFT'),
    (gen_random_uuid(), NOW(), NOW(), u1, 'A Guerra dos Emboabas',
$t$A chegada de tanta gente às minas gerou ==disputas pelo controle do ouro==.

De um lado estavam os **paulistas**, que tinham descoberto as minas e queriam a exclusividade. Do outro, os ==emboabas==, como eram chamados os forasteiros, vindos de Portugal e de outras capitanias.

Entre ==1707 e 1709==, os dois grupos se enfrentaram na **Guerra dos Emboabas**.

O resultado:
1. Os emboabas venceram;
2. A Coroa aproveitou o conflito para **aumentar seu controle** sobre a região;
3. Em 1709, criou a capitania de **São Paulo e Minas do Ouro**.$t$,
     NULL, '**Para lembrar:** na ==Guerra dos Emboabas (1707-1709)==, paulistas e forasteiros disputaram as minas, e a Coroa aumentou seu controle.', 3, 'TEXT_LEFT'),
    (gen_random_uuid(), NOW(), NOW(), u1, 'O trabalho nas minas',
$t$Quem fazia o trabalho pesado nas minas eram, em sua maioria, ==africanos escravizados==.

- o ==tráfico de africanos aumentou== muito para atender às minas;
- muitos vinham da região da **Costa da Mina**, na África Ocidental, onde já se conheciam técnicas de **mineração e metalurgia**;
- o trabalho era duro e perigoso, dentro dos rios e nas galerias.

> 💡 **Curiosidade:** alguns escravizados conseguiam juntar ouro e ==comprar a própria liberdade== (a alforria). Outros fugiram e formaram quilombos, como o **Quilombo do Campo Grande**, um dos maiores de Minas.$t$,
     NULL, '**Para lembrar:** a riqueza do ouro veio do ==trabalho de africanos escravizados==, que também trouxeram conhecimentos de mineração.', 4, 'TEXT_LEFT');

    -- -----------------------------------------------------------------
    -- Unidade 2: A Sociedade do Ouro
    -- -----------------------------------------------------------------
    INSERT INTO unit_contents (id, created_date_at, updated_date_at, unit_id, title, content, image_url, hint, page_order, layout) VALUES
    (gen_random_uuid(), NOW(), NOW(), u2, 'Vilas e cidades',
$t$Com o ouro, a colônia ficou mais **urbana**. Surgiram vilas como ==Vila Rica== (atual Ouro Preto), **Mariana** e **São João del-Rei**.

Nelas viviam:
- **comerciantes**, artesãos e tropeiros, que abasteciam as minas;
- **funcionários da Coroa** e padres;
- **escravizados** e muitos **libertos**.

O centro da economia colonial passou do Nordeste para o ==Sudeste==. Em ==1763==, a capital foi transferida de **Salvador** para o **Rio de Janeiro**, porto por onde o ouro seguia para Portugal.$t$,
     NULL, '**Para lembrar:** o ouro ==levou a economia para o Sudeste==; em 1763 a capital foi para o Rio de Janeiro.', 1, 'TEXT_LEFT'),
    (gen_random_uuid(), NOW(), NOW(), u2, 'Impostos e controle da Coroa',
$t$A Coroa queria garantir sua parte do ouro e criou vários mecanismos de controle:
1. **O quinto**: ==20% de todo o ouro== encontrado pertencia ao rei;
2. **As Casas de Fundição** (a partir de 1720): o ouro em pó tinha de ser derretido em barras, que já saíam com o quinto descontado;
3. **A derrama**: quando a região não entregava a quantidade mínima de ouro do ano, ==a cobrança atrasada era feita à força== sobre toda a população.

Esse controle rígido gerava revolta. Em **1720**, a **Revolta de Filipe dos Santos**, em Vila Rica, protestou contra as Casas de Fundição.$t$,
     NULL, '**Para lembrar:** a Coroa cobrava o ==quinto (20% do ouro)== e ameaçava com a ==derrama== quando a meta não era paga.', 2, 'TEXT_LEFT'),
    (gen_random_uuid(), NOW(), NOW(), u2, 'Arte e fé nas Minas',
$t$A riqueza do ouro financiou igrejas cheias de detalhes, no estilo chamado ==barroco mineiro==.

Grandes artistas desse período:
- **Antônio Francisco Lisboa**, o ==Aleijadinho==, escultor e arquiteto, filho de um português com uma mulher escravizada;
- **Manuel da Costa Ataíde**, o Mestre Ataíde, pintor de igrejas de Mariana e Ouro Preto.

As **irmandades religiosas** organizavam boa parte da vida social. Os negros tinham as suas, como a de **Nossa Senhora do Rosário**, que ajudavam seus membros e chegavam a comprar alforrias.

> 💡 **Curiosidade:** Ouro Preto é hoje ==Patrimônio Mundial da UNESCO==, por causa das igrejas e casarões desse período.$t$,
     NULL, '**Para lembrar:** o ouro financiou o ==barroco mineiro==, com artistas como Aleijadinho e Mestre Ataíde.', 3, 'TEXT_LEFT'),
    (gen_random_uuid(), NOW(), NOW(), u2, 'Libertos na sociedade mineira',
$t$Minas teve uma das maiores populações de ==pessoas libertas== da colônia.

- muitos libertos trabalhavam como **artesãos**, músicos, comerciantes e faiscadores (garimpeiros);
- alguns conseguiram juntar bens e ter influência;
- ainda assim, enfrentavam ==preconceito== e leis que limitavam seus direitos.

> 💡 **Curiosidade:** **Chica da Silva**, mulher negra que foi escravizada e conquistou a liberdade, tornou-se uma das figuras mais conhecidas do **Arraial do Tejuco**, a região dos diamantes.$t$,
     NULL, '**Para lembrar:** Minas teve ==muitos libertos==, que trabalhavam em várias funções, mas ainda enfrentavam preconceito.', 4, 'TEXT_LEFT');

    -- -----------------------------------------------------------------
    -- Unidade 3: A Inconfidência Mineira
    -- -----------------------------------------------------------------
    INSERT INTO unit_contents (id, created_date_at, updated_date_at, unit_id, title, content, image_url, hint, page_order, layout) VALUES
    (gen_random_uuid(), NOW(), NOW(), u3, 'A crise do ouro',
$t$Na segunda metade do século XVIII, o ouro começou a ==ficar mais escasso==: os rios e as minas de superfície se esgotavam.

Mesmo assim, a Coroa ==não diminuiu a cobrança==:
- as metas de ouro deixaram de ser atingidas;
- a dívida da região com a Coroa só crescia;
- em **1789**, o governo anunciou uma nova **derrama**.

A ameaça de cobrança à força deixou a elite e a população de Minas ==insatisfeitas==.$t$,
     NULL, '**Para lembrar:** com o ==ouro cada vez mais escasso== e a ameaça da derrama, a insatisfação em Minas cresceu.', 1, 'TEXT_LEFT'),
    (gen_random_uuid(), NOW(), NOW(), u3, 'Os inconfidentes',
$t$Um grupo de moradores de Vila Rica passou a planejar uma revolta contra o domínio português: a ==Inconfidência Mineira== (1789).

Quem participava:
- **poetas**, como Tomás Antônio Gonzaga e Cláudio Manuel da Costa;
- **padres**, **militares** e **proprietários** de terras e minas;
- o alferes **Joaquim José da Silva Xavier**, o ==Tiradentes==.

Inspirados pela ==Independência dos Estados Unidos== (1776) e pelas ideias do **Iluminismo**, eles planejavam:
- uma **república** independente em Minas;
- uma **universidade** em Vila Rica;
- começar a revolta no dia da derrama.

> ⚠️ **Importante:** a maioria dos inconfidentes ==não pretendia acabar com a escravidão==. Muitos deles eram donos de escravizados.$t$,
     NULL, '**Para lembrar:** a Inconfidência (1789) queria ==uma república em Minas==, inspirada na independência dos EUA, mas não planejava o fim da escravidão.', 2, 'TEXT_LEFT'),
    (gen_random_uuid(), NOW(), NOW(), u3, 'A denúncia e Tiradentes',
$t$A revolta ==não chegou a acontecer==.
1. Em 1789, **Joaquim Silvério dos Reis**, um dos envolvidos, denunciou o plano ao governo em troca do ==perdão de suas dívidas==;
2. O governo suspendeu a derrama e prendeu os inconfidentes;
3. A maioria foi condenada ao **exílio** na África;
4. **Tiradentes** assumiu a responsabilidade e foi ==enforcado no Rio de Janeiro, em 21 de abril de 1792==.

Tiradentes, que não era rico como a maior parte do grupo, recebeu a punição mais dura.$t$,
     NULL, '**Para lembrar:** denunciada em 1789, a Inconfidência fracassou, e ==Tiradentes foi enforcado em 1792==.', 3, 'TEXT_LEFT'),
    (gen_random_uuid(), NOW(), NOW(), u3, 'O legado da Inconfidência',
$t$Muito tempo depois, a Inconfidência ganhou um novo significado:
- com a **Proclamação da República** (1889), ==Tiradentes virou herói nacional== e símbolo da luta pela liberdade;
- o dia **21 de abril** tornou-se feriado nacional;
- a bandeira de Minas Gerais traz o lema dos inconfidentes: ==Libertas quae sera tamen==, "liberdade ainda que tardia".

A Inconfidência foi uma das revoltas que anunciaram a crise do domínio português, como você verá no evento da **Independência do Brasil**.$t$,
     NULL, '**Para lembrar:** a República transformou ==Tiradentes em herói nacional==; 21 de abril é feriado até hoje.', 4, 'TEXT_LEFT');

    -- -----------------------------------------------------------------
    -- Exercícios de fixação
    -- -----------------------------------------------------------------
    INSERT INTO activities (id, created_date_at, updated_date_at, unit_id, history_event_id, type, title, minimum_score) VALUES
        (a1, NOW(), NOW(), u1, NULL, 'FIXATION', 'Exercícios de Fixação - A Descoberta do Ouro', NULL),
        (a2, NOW(), NOW(), u2, NULL, 'FIXATION', 'Exercícios de Fixação - A Sociedade do Ouro', NULL),
        (a3, NOW(), NOW(), u3, NULL, 'FIXATION', 'Exercícios de Fixação - A Inconfidência Mineira', NULL),
        (av, NOW(), NOW(), NULL, ev, 'ASSESSMENT', 'Avaliação Final - Mineração e Inconfidência Mineira', 70);

    PERFORM pg_temp.v39_questao(a1, 1, 'MULTIPLE_CHOICE',
        'Onde e quando foi encontrado ouro em grande quantidade na colônia?',
        'Os bandeirantes paulistas encontraram o ouro entre 1693 e 1695.',
        'O ouro foi encontrado no fim do século XVII, na região que passou a se chamar Minas Gerais.',
        'Em Minas Gerais, no fim do século XVII', 'Na Bahia, no começo do século XVI', 'Em Pernambuco, durante o domínio holandês', 'No Rio de Janeiro, depois da chegada da Corte');
    PERFORM pg_temp.v39_questao(a1, 2, 'MULTIPLE_CHOICE',
        'O que foi a Guerra dos Emboabas?',
        'Lembre-se de quem eram os paulistas e de quem eram os emboabas.',
        'Entre 1707 e 1709, paulistas e forasteiros (emboabas) disputaram o controle das minas. Os emboabas venceram.',
        'Um conflito entre paulistas e forasteiros pelo controle das minas', 'Uma guerra entre Portugal e a Holanda pelo ouro', 'Uma revolta dos indígenas contra os bandeirantes', 'A luta dos mineiros pela independência do Brasil');
    PERFORM pg_temp.v39_questao(a1, 3, 'MULTIPLE_CHOICE',
        'Por que a descoberta do ouro aumentou o tráfico de africanos escravizados?',
        'Pense em quem fazia o trabalho pesado nas minas.',
        'As minas precisavam de muitos trabalhadores, e o trabalho pesado era feito por africanos escravizados. Por isso o tráfico cresceu.',
        'Porque as minas precisavam de muitos trabalhadores, e o trabalho pesado era feito por escravizados', 'Porque os africanos eram os donos das minas', 'Porque os indígenas passaram a ser contratados como assalariados', 'Porque Portugal proibiu o trabalho nos engenhos');
    PERFORM pg_temp.v39_questao(a1, 4, 'TRUE_FALSE',
        'As bandeiras ampliaram o território português, mas trouxeram violência e escravização aos povos indígenas.',
        'Lembre-se do que os bandeirantes buscavam no interior.',
        'É verdadeiro: as bandeiras levaram o território além de Tordesilhas, mas atacaram e escravizaram povos indígenas.',
        'Verdadeiro');

    PERFORM pg_temp.v39_questao(a2, 1, 'MULTIPLE_CHOICE',
        'O que era o quinto?',
        'O nome já dá uma pista: uma parte de cinco.',
        'O quinto era a parte de 20% de todo o ouro encontrado, que pertencia ao rei de Portugal.',
        'A parte de 20% de todo o ouro, que pertencia ao rei', 'Um imposto sobre o açúcar exportado', 'A quinta parte das terras, dada aos colonos', 'A taxa paga para entrar nas vilas mineiras');
    PERFORM pg_temp.v39_questao(a2, 2, 'MULTIPLE_CHOICE',
        'Por que a capital da colônia foi transferida para o Rio de Janeiro em 1763?',
        'Por qual porto o ouro de Minas seguia para Portugal?',
        'Com o ouro, o centro da economia passou para o Sudeste, e o ouro saía pelo porto do Rio de Janeiro.',
        'Porque o centro da economia passou para o Sudeste, e o ouro saía pelo porto do Rio', 'Porque Salvador foi tomada pelos holandeses', 'Porque a família real já morava no Rio', 'Porque o Rio era a cidade mais antiga da colônia');
    PERFORM pg_temp.v39_questao(a2, 3, 'MULTIPLE_CHOICE',
        'Quem foi Aleijadinho?',
        'Lembre-se das igrejas do barroco mineiro.',
        'Antônio Francisco Lisboa, o Aleijadinho, foi escultor e arquiteto do barroco mineiro, filho de um português com uma mulher escravizada.',
        'Escultor e arquiteto do barroco mineiro, filho de uma mulher escravizada', 'O bandeirante que encontrou o ouro', 'O líder da Guerra dos Emboabas', 'O governador que criou as Casas de Fundição');
    PERFORM pg_temp.v39_questao(a2, 4, 'TRUE_FALSE',
        'Em Minas, as pessoas libertas tinham os mesmos direitos que os brancos e não sofriam preconceito.',
        'Lembre-se do que a página sobre os libertos diz sobre direitos.',
        'É falso: os libertos trabalhavam em várias funções, mas enfrentavam preconceito e leis que limitavam seus direitos.',
        'Falso');

    PERFORM pg_temp.v39_questao(a3, 1, 'MULTIPLE_CHOICE',
        'O que os inconfidentes planejavam?',
        'Eles se inspiraram na independência dos Estados Unidos.',
        'Os inconfidentes planejavam uma república independente em Minas Gerais, com uma universidade em Vila Rica.',
        'Criar uma república independente em Minas Gerais', 'Devolver as minas aos bandeirantes', 'Levar a capital de volta para Salvador', 'Fazer de Minas uma colônia da Inglaterra');
    PERFORM pg_temp.v39_questao(a3, 2, 'MULTIPLE_CHOICE',
        'O que levou à descoberta do plano da Inconfidência?',
        'Um dos envolvidos contou tudo ao governo. O que ele ganharia com isso?',
        'Joaquim Silvério dos Reis denunciou o plano em troca do perdão de suas dívidas, e os inconfidentes foram presos.',
        'A denúncia de Joaquim Silvério dos Reis, em troca do perdão de suas dívidas', 'Uma carta de Tiradentes ao rei', 'A invasão de Vila Rica pelos franceses', 'A vitória dos emboabas na guerra');
    PERFORM pg_temp.v39_questao(a3, 3, 'MULTIPLE_CHOICE',
        'Por que Tiradentes recebeu a punição mais dura entre os inconfidentes?',
        'Compare a situação de Tiradentes com a dos outros participantes, como os poetas e proprietários.',
        'Tiradentes assumiu a responsabilidade e não tinha a riqueza nem a influência da maioria do grupo, que acabou exilada.',
        'Porque assumiu a responsabilidade e não tinha a riqueza e a influência dos outros', 'Porque era o único que queria abolir a escravidão', 'Porque tinha comandado a Guerra dos Emboabas', 'Porque era o inconfidente mais rico de Minas');
    PERFORM pg_temp.v39_questao(a3, 4, 'TRUE_FALSE',
        'A maioria dos inconfidentes planejava acabar com a escravidão.',
        'Lembre-se de quem eram os inconfidentes e do que muitos deles possuíam.',
        'É falso: a maioria não pretendia acabar com a escravidão, e muitos eram donos de escravizados.',
        'Falso');

    -- -----------------------------------------------------------------
    -- Avaliação final
    -- -----------------------------------------------------------------
    PERFORM pg_temp.v39_questao(av, 1, 'MULTIPLE_CHOICE',
        'Qual foi uma consequência da descoberta do ouro para a colônia?', NULL,
        'O ouro levou milhares de pessoas ao interior e fez surgir vilas como Vila Rica, Mariana e São João del-Rei.',
        'A ocupação do interior e o crescimento das vilas', 'O fim da escravidão nas minas', 'A volta da capital para Salvador', 'O abandono do Sudeste pela população');
    PERFORM pg_temp.v39_questao(av, 2, 'MULTIPLE_CHOICE',
        'Qual era a função das Casas de Fundição?', NULL,
        'Nas Casas de Fundição, o ouro em pó era derretido em barras, que já saíam com o quinto descontado.',
        'Derreter o ouro em barras e já descontar o quinto', 'Fabricar moedas para a Inglaterra', 'Produzir ferramentas para os bandeirantes', 'Guardar o ouro dos inconfidentes');
    PERFORM pg_temp.v39_questao(av, 3, 'TRUE_FALSE',
        'Muitos africanos escravizados trouxeram conhecimentos de mineração e metalurgia da África.', NULL,
        'É verdadeiro: muitos vinham da Costa da Mina, onde já se conheciam técnicas de mineração e metalurgia.',
        'Verdadeiro');
    PERFORM pg_temp.v39_questao(av, 4, 'TRUE_FALSE',
        'A Inconfidência Mineira conseguiu tornar Minas Gerais independente por alguns anos.', NULL,
        'É falso: a revolta foi denunciada em 1789, antes de começar, e os inconfidentes foram presos.',
        'Falso');
    PERFORM pg_temp.v39_questao(av, 5, 'MULTIPLE_CHOICE',
        'Quais ideias inspiraram os inconfidentes?', NULL,
        'Os inconfidentes se inspiraram na Independência dos Estados Unidos (1776) e nas ideias do Iluminismo.',
        'A Independência dos Estados Unidos e o Iluminismo', 'A Proclamação da República no Brasil', 'A Revolução Industrial na Inglaterra', 'As ideias dos bandeirantes paulistas');
    PERFORM pg_temp.v39_questao(av, 6, 'FILL_IN_THE_BLANK',
        'O alferes enforcado em 1792 por participar da Inconfidência Mineira ficou conhecido como ___________.', NULL,
        'Joaquim José da Silva Xavier, o Tiradentes, foi enforcado no Rio de Janeiro em 21 de abril de 1792.',
        'Tiradentes', 'Joaquim José da Silva Xavier');
    PERFORM pg_temp.v39_questao(av, 7, 'MULTIPLE_CHOICE',
        'Por que a ameaça de uma nova derrama, em 1789, aumentou a revolta em Minas?', NULL,
        'O ouro estava cada vez mais escasso, e a derrama cobraria à força a dívida de toda a população.',
        'Porque o ouro estava escasso e a cobrança à força atingiria toda a população', 'Porque o ouro tinha acabado de ser descoberto', 'Porque a derrama libertaria os escravizados', 'Porque a Coroa queria comprar as minas');
    PERFORM pg_temp.v39_questao(av, 8, 'TRUE_FALSE',
        'O barroco mineiro foi financiado pela riqueza do ouro.', NULL,
        'É verdadeiro: a riqueza do ouro financiou as igrejas do barroco mineiro, com artistas como Aleijadinho e Mestre Ataíde.',
        'Verdadeiro');
END
$mig$;

DROP FUNCTION pg_temp.v39_questao(UUID, INT, TEXT, TEXT, TEXT, TEXT, TEXT, TEXT, TEXT, TEXT);
