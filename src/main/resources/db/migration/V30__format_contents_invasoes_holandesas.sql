-- =====================================================================
-- V30: evento "Invasões Holandesas"
--  * texto em blocos, com tópicos e ==destaques== (P02);
--  * "Para lembrar" no campo hint (P42);
--  * marcos ausentes: Recife e Olinda (1630), Calabar, Insurreição Pernambucana,
--    Batalhas dos Guararapes, Paz de Haia (1661), sinagoga de Recife (P15);
--  * indígenas e africanos como sujeitos: Felipe Camarão, Henrique Dias,
--    Palmares, tráfico de escravizados (P24);
--  * a unidade 3 repetia o endividamento da unidade 2: agora conta a
--    Insurreição e a expulsão em ordem (P22);
--  * dicas e explicações nos exercícios de fixação.
--
-- Cada página só é atualizada se o texto ainda for o original (md5).
-- =====================================================================

-- ---------------------------------------------------------------------
-- Unidade 1: Disputa pelo Brasil
-- ---------------------------------------------------------------------

UPDATE unit_contents SET updated_date_at = NOW(),
    hint = '**Para lembrar:** o ==açúcar do Nordeste==, principalmente de Pernambuco, era a riqueza que atraía outras potências europeias.',
    content = $txt$Durante o período colonial, o Brasil despertava grande interesse de outras potências europeias, principalmente por causa da ==produção de açúcar==.

Por que o Nordeste era tão cobiçado?
- **Pernambuco** era uma das regiões mais lucrativas da colônia portuguesa;
- a **Holanda** já participava do **comércio e do financiamento** do açúcar;
- o Brasil tinha uma ==posição estratégica no Atlântico==, que facilitava as rotas comerciais.

Controlar essas regiões significava **lucros elevados** e mais influência no comércio internacional, o que aumentava a **rivalidade** entre as potências europeias.$txt$
WHERE md5(content) = 'd0419f812e2f16750fde015fe74dbac9';

UPDATE unit_contents SET updated_date_at = NOW(),
    hint = '**Para lembrar:** com a ==União Ibérica== (1580-1640), Portugal ficou sob o rei da Espanha, inimiga da Holanda. Os parceiros viraram inimigos.',
    content = $txt$Antes das invasões, os holandeses eram **parceiros comerciais** de Portugal:
- **financiavam** engenhos;
- **transportavam** e **vendiam** o açúcar na Europa.

Essa relação mudou com a ==União Ibérica (1580-1640)==, quando Portugal passou a ser governado pelo **rei da Espanha**. Como a Espanha era **inimiga da Holanda**, os holandeses passaram a atacar territórios portugueses, incluindo o Brasil.

> 💡 **Curiosidade:** um conflito na **Europa** transformou parceiros comerciais em inimigos **na colônia**. Os territórios dos dois lados do oceano estavam interligados.$txt$
WHERE md5(content) = 'ffc4b1663ff458f32bbfec9187f9a82b';

UPDATE unit_contents SET updated_date_at = NOW(),
    hint = '**Para lembrar:** a primeira invasão foi na ==Bahia, em 1624==. Os holandeses tomaram Salvador, mas foram expulsos em 1625.',
    content = $txt$A primeira tentativa de invasão holandesa aconteceu na ==Bahia, em 1624==.

O que aconteceu:
1. Os holandeses **ocuparam Salvador**, então capital da colônia;
2. Em **1625**, foram **expulsos** por forças portuguesas e espanholas.

O que essa tentativa mostrou:
- o Brasil era **vulnerável** a invasões;
- era preciso **reforçar a defesa** da colônia;
- os holandeses **aprenderam com o erro** e planejaram melhor a invasão seguinte.$txt$
WHERE md5(content) = 'c3aa5d2fba5c8b90fb107b896c622673';

UPDATE unit_contents SET updated_date_at = NOW(),
    hint = '**Para lembrar:** em ==1630== a Companhia das Índias Ocidentais tomou Olinda e Recife e dominou parte do Nordeste por ==mais de 20 anos==.',
    content = $txt$Em ==1630==, a **Companhia das Índias Ocidentais**, empresa holandesa, iniciou uma nova invasão, dessa vez em **Pernambuco**, o centro da produção de açúcar.

Dessa vez a invasão deu certo:
- os holandeses tomaram **Olinda** e **Recife**;
- aos poucos, dominaram partes do **Nordeste**;
- a ocupação durou ==mais de duas décadas==.

Ao controlar Pernambuco, região com muitos **engenhos**, os holandeses garantiam acesso direto à principal riqueza da colônia.

> 💡 **Curiosidade:** **Domingos Fernandes Calabar**, nascido na colônia, conhecia bem a região e passou a ajudar os holandeses. Por isso, foi considerado traidor pelos portugueses e executado em 1635.$txt$
WHERE md5(content) = '06fb87b3213db0d0a11745185cde8088';

-- ---------------------------------------------------------------------
-- Unidade 2: Os Holandeses no Nordeste
-- ---------------------------------------------------------------------

UPDATE unit_contents SET updated_date_at = NOW(),
    hint = '**Para lembrar:** ==Maurício de Nassau== governou o Brasil holandês de 1637 a 1644, com uma administração considerada moderna.',
    content = $txt$Após conquistar partes do Nordeste, os holandeses organizaram a administração do território. O principal líder desse período foi ==Maurício de Nassau==, que governou entre **1637 e 1644**.

O que marcou o governo de Nassau:
- **melhorias urbanas** e planejamento das cidades;
- **incentivo à produção** de açúcar;
- **organização administrativa**, para tornar a colônia mais eficiente e lucrativa.

Nassau procurou equilibrar interesses econômicos e sociais, trazendo **certa estabilidade** à região.$txt$
WHERE md5(content) = '15813bfb8d65dc6cd8178381e18fdda4';

UPDATE unit_contents SET updated_date_at = NOW(),
    hint = '**Para lembrar:** no governo de Nassau, ==Recife ganhou pontes e ruas planejadas== e artistas e cientistas registraram a vida no Brasil.',
    content = $txt$Durante o governo de Nassau, ==Recife== passou por grandes transformações:
- **pontes**, ruas planejadas e prédios administrativos;
- tornou-se um dos principais **centros** da região.

Nassau também trouxe **artistas e cientistas**, que registraram a fauna, a flora e a sociedade local:
- os pintores **Frans Post** e **Albert Eckhout**, que retrataram paisagens, indígenas e africanos;
- os estudiosos **Georg Marcgraf** e **Willem Piso**, que descreveram plantas, animais e doenças.

> 💡 **Curiosidade:** esses registros são ==fontes históricas== importantes até hoje para estudar o Brasil do século XVII.$txt$
WHERE md5(content) = 'b650072dffc59b91d19344011ca9d775';

UPDATE unit_contents SET updated_date_at = NOW(),
    hint = '**Para lembrar:** no Brasil holandês, ==católicos, protestantes e judeus conviveram==, mas não em condição de igualdade.',
    content = $txt$Diferente do domínio português, o período holandês teve ==certa tolerância religiosa==.

Quem conviveu na região:
- **católicos**;
- **protestantes**, a religião dos holandeses;
- **judeus**, muitos deles vindos de Portugal e da Holanda.

Essa convivência aumentou a **diversidade cultural** e favoreceu o comércio, já que diferentes grupos podiam participar das atividades econômicas.

> 💡 **Curiosidade:** em Recife foi fundada a ==primeira sinagoga das Américas==, a Kahal Zur Israel.

Mesmo assim, a convivência **não era igualitária**: ainda havia tensões e restrições.$txt$
WHERE md5(content) = '8d92cb4eb45d0a50459f74b06b8148db';

UPDATE unit_contents SET updated_date_at = NOW(),
    hint = '**Para lembrar:** os holandeses mantiveram o açúcar e a escravidão, e os senhores de engenho ==ficaram endividados== com eles.',
    content = $txt$Os holandeses continuaram investindo na produção de ==açúcar==, mantendo engenhos em funcionamento e **financiando** a produção.

O problema das dívidas:
- muitos produtores pegaram **empréstimos** com os financiadores holandeses;
- isso criava ==dependência financeira==;
- as tensões entre colonos e administradores aumentavam.

> ⚠️ **Importante:** o domínio holandês ==não acabou com a escravidão==. Para garantir trabalhadores nos engenhos, a Companhia chegou a tomar **Luanda**, em Angola (1641), um dos principais portos do tráfico de africanos escravizados.$txt$
WHERE md5(content) = '44eb40877ed52d488ab514287818e818';

UPDATE unit_contents SET updated_date_at = NOW(),
    hint = '**Para lembrar:** a ==saída de Nassau em 1644== enfraqueceu o governo holandês e abriu caminho para a revolta.',
    content = $txt$Apesar das melhorias, a presença holandesa gerou **conflitos** com colonos portugueses e luso-brasileiros.

As tensões aumentaram depois da ==saída de Maurício de Nassau, em 1644==:
- a administração holandesa ficou **enfraquecida**;
- o controle político e social ficou mais **instável**;
- surgiu espaço para **movimentos de resistência**.

> 💡 **Curiosidade:** nesse período de conflitos, o ==Quilombo dos Palmares==, formado por africanos que fugiam da escravidão, cresceu na serra da Barriga, em Alagoas. Os holandeses também enviaram expedições contra ele.$txt$
WHERE md5(content) = 'a364c208ac4fbfcb0dba37b6f418c3f7';

-- ---------------------------------------------------------------------
-- Unidade 3: Consequências das Invasões
-- (ordem: revolta -> expulsão -> efeitos)
-- ---------------------------------------------------------------------

UPDATE unit_contents SET updated_date_at = NOW(),
    hint = '**Para lembrar:** os holandeses levaram a técnica do açúcar para o ==Caribe==, e a concorrência derrubou os lucros do Nordeste.',
    content = $txt$As invasões holandesas afetaram profundamente a economia do Nordeste, principalmente a **produção de açúcar**.

O que aconteceu depois da expulsão:
1. Os holandeses levaram **conhecimentos técnicos** e **mudas de cana** para o ==Caribe== (as Antilhas);
2. Lá, passaram a produzir açúcar e criaram **concorrência** para o açúcar brasileiro;
3. Os **lucros** da colônia portuguesa caíram.

Com o tempo, o Brasil ==perdeu parte do destaque== que tinha na produção mundial de açúcar.$txt$
WHERE md5(content) = '9e51784017c85e1c2d4bedbc012bc87f';

UPDATE unit_contents SET updated_date_at = NOW(),
    title = 'Guararapes e a expulsão dos holandeses',
    hint = '**Para lembrar:** a expulsão, em ==1654==, reuniu colonos, ==indígenas (Felipe Camarão) e negros (Henrique Dias)==, com vitórias nos Guararapes.',
    content = $txt$A resistência levou a conflitos armados que terminaram com a ==expulsão dos holandeses em 1654==.

As vitórias mais importantes foram as ==Batalhas dos Guararapes== (1648 e 1649), perto de Recife.

A luta reuniu grupos diferentes:
- **colonos** portugueses e luso-brasileiros, como **João Fernandes Vieira** e **André Vidal de Negreiros**;
- **indígenas** potiguara, liderados por ==Felipe Camarão==;
- **negros**, liderados por ==Henrique Dias==.

Esse momento fortaleceu a **organização militar** local e um **sentimento de pertencimento** à terra entre os habitantes da colônia.

> 💡 **Curiosidade:** em **1661**, pela **Paz de Haia**, Portugal pagou uma indenização à Holanda para que ela desistisse de vez do Nordeste.$txt$
WHERE md5(content) = '6167033c1c34ca9450593f35fc516053';

-- Antes repetia "Economia açucareira sob domínio holandês". Agora conta a revolta que as dívidas provocaram.
UPDATE unit_contents SET updated_date_at = NOW(),
    title = 'A Insurreição Pernambucana',
    hint = '**Para lembrar:** a ==cobrança das dívidas== após a saída de Nassau foi um dos estopins da ==Insurreição Pernambucana (1645)==.',
    content = $txt$Durante o domínio holandês, muitos senhores de engenho contraíram **dívidas** para manter a produção.

Como a revolta começou:
1. Nassau deixou o Brasil em **1644**;
2. A Companhia passou a ==cobrar as dívidas com rigor==;
3. Em ==1645==, começou a **Insurreição Pernambucana**, revolta contra o domínio holandês.

Além das dívidas, pesavam as **diferenças religiosas** entre católicos e protestantes e a vontade de voltar ao domínio português, já livre da Espanha desde **1640**.$txt$
WHERE md5(content) = '5ff30cba60e379d2e272eedf9d6e898c';

UPDATE unit_contents SET updated_date_at = NOW(),
    hint = '**Para lembrar:** depois das invasões, Portugal ==reforçou a defesa e a administração== da colônia.',
    content = $txt$Após as invasões, Portugal ==aumentou o controle== sobre o Brasil.

Por quê? Ficou claro que o território era **estratégico** e precisava de mais proteção contra novas invasões.

O que mudou:
- **fortificações** foram reforçadas;
- a **presença administrativa** da Coroa aumentou;
- houve mais esforço para garantir a **segurança** e a **estabilidade** da colônia.$txt$
WHERE md5(content) = 'fbd0169bc251854289e51b082c301603';

UPDATE unit_contents SET updated_date_at = NOW(),
    hint = '**Para lembrar:** as invasões mostraram a ==importância estratégica do Brasil== e deixaram marcas na economia e na cultura do Nordeste.',
    content = $txt$As invasões holandesas deixaram **marcas** importantes na história do Brasil:
- na **economia**, com a perda de espaço do açúcar brasileiro;
- na **organização territorial** e na defesa da colônia;
- na **cultura** do Nordeste, como as construções e os registros do período de Nassau.

Esse período mostrou a ==importância estratégica do Brasil== no cenário internacional. Muitas dessas mudanças ainda podem ser percebidas na formação histórica e cultural da região.$txt$
WHERE md5(content) = '862393ba84bac4cee4443a11a30132cc';


-- ---------------------------------------------------------------------
-- Exercícios de fixação: dica (pista) e explicação da resposta
-- ---------------------------------------------------------------------

UPDATE questions q SET updated_date_at = NOW(), hint = v.hint, explanation = v.explanation
FROM (VALUES
    ('A União Ibérica contribuiu para as invasões holandesas no Brasil.',
     'Lembre-se de quem governava Portugal entre 1580 e 1640 e de quem era inimigo da Holanda.',
     'Durante a União Ibérica, Portugal ficou sob o rei da Espanha, inimiga da Holanda. Por isso os holandeses passaram a atacar o Brasil.'),
    ('Por que o Nordeste brasileiro era alvo de interesse dos holandeses?',
     'Pense no produto mais lucrativo da colônia, que os holandeses já ajudavam a vender na Europa.',
     'O Nordeste, principalmente Pernambuco, concentrava a produção de açúcar, a maior riqueza da colônia.'),
    ('Qual foi a primeira região invadida pelos holandeses no Brasil?',
     'A primeira invasão foi em 1624, na cidade que era a capital da colônia.',
     'Em 1624, os holandeses tomaram Salvador, na Bahia, mas foram expulsos no ano seguinte.'),
    ('Durante o domínio holandês, Recife não recebeu nenhum investimento urbano.',
     'Lembre-se das pontes e das ruas planejadas do governo de Nassau.',
     'É falso: no governo de Maurício de Nassau, Recife ganhou pontes, ruas planejadas e prédios administrativos.'),
    ('Quem governou o Brasil holandês durante seu período mais organizado?',
     'Ele governou entre 1637 e 1644 e trouxe artistas e cientistas para o Brasil.',
     'Maurício de Nassau governou o Brasil holandês de 1637 a 1644, com melhorias urbanas e organização administrativa.'),
    ('Qual atividade econômica foi mantida pelos holandeses?',
     'Os holandeses invadiram justamente a região dos engenhos.',
     'Os holandeses continuaram investindo na produção de açúcar, financiando os engenhos.'),
    ('A expulsão dos holandeses aconteceu sem participação de indígenas e negros.',
     'Lembre-se de Felipe Camarão e Henrique Dias.',
     'É falso: indígenas liderados por Felipe Camarão e negros liderados por Henrique Dias lutaram nas Batalhas dos Guararapes.'),
    ('Por que a economia do Nordeste foi afetada após a saída dos holandeses?',
     'Para onde os holandeses levaram as mudas de cana e o conhecimento sobre o açúcar?',
     'Os holandeses passaram a produzir açúcar no Caribe, criando concorrência e reduzindo os lucros do açúcar brasileiro.'),
    ('Após a saída dos holandeses, houve aumento da concorrência no mercado de açúcar.',
     'Pense no açúcar que passou a ser produzido nas Antilhas.',
     'É verdadeiro: com a produção holandesa no Caribe, o açúcar brasileiro ganhou concorrentes e perdeu espaço.')
) AS v(statement, hint, explanation)
WHERE q.statement = v.statement
  AND q.hint IS NULL
  AND q.activity_id IN (
      SELECT a.id FROM activities a
      JOIN units u ON u.id = a.unit_id
      JOIN history_events e ON e.id = u.history_event_id
      WHERE e.name = 'Invasões Holandesas'
  );


-- ---------------------------------------------------------------------
-- Ordem cronológica na unidade 3: Insurreição (1645) -> Guararapes e
-- expulsão (1648-1654) -> impactos econômicos (depois da expulsão).
-- Só reordena se as três páginas ainda estiverem na ordem original.
-- ---------------------------------------------------------------------

UPDATE unit_contents c SET updated_date_at = NOW(),
    page_order = CASE c.title
        WHEN 'A Insurreição Pernambucana' THEN 1
        WHEN 'Guararapes e a expulsão dos holandeses' THEN 2
        WHEN 'Impactos econômicos no Nordeste' THEN 3
    END
WHERE c.title IN ('A Insurreição Pernambucana', 'Guararapes e a expulsão dos holandeses', 'Impactos econômicos no Nordeste')
  AND (SELECT count(*) FROM unit_contents x
       WHERE x.unit_id = c.unit_id
         AND ((x.title = 'Impactos econômicos no Nordeste' AND x.page_order = 1)
           OR (x.title = 'Guararapes e a expulsão dos holandeses' AND x.page_order = 2)
           OR (x.title = 'A Insurreição Pernambucana' AND x.page_order = 3))) = 3;
