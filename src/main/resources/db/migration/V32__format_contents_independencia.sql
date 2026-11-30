-- =====================================================================
-- V32: evento "Independência do Brasil"
--  * texto em blocos, com tópicos e ==destaques== (P02);
--  * "Para lembrar" no campo hint (P42);
--  * marcos ausentes: Inconfidência Mineira (1789), Conjuração Baiana
--    (1798), Revolução Pernambucana (1817), Dia do Fico (9/1/1822),
--    Leopoldina e José Bonifácio, Confederação do Equador (1824),
--    indenização de 1825 (P15, ajuda também na lacuna 1654-1808 do P21);
--  * negros, indígenas e mulheres na guerra da Bahia; o medo de uma
--    revolta escrava e a manutenção da escravidão (P24);
--  * "A presença da Corte" repetia o evento anterior: ficou só o
--    essencial (P22);
--  * dicas e explicações nos exercícios de fixação.
--
-- Cada página só é atualizada se o texto ainda for o original (md5).
-- =====================================================================

-- ---------------------------------------------------------------------
-- Unidade 1: Caminho para a Independência
-- ---------------------------------------------------------------------

UPDATE unit_contents SET updated_date_at = NOW(),
    hint = '**Para lembrar:** o ==pacto colonial== fazia as riquezas daqui beneficiarem Portugal, e isso gerou insatisfação.',
    content = $txt$Durante grande parte de sua história, o Brasil foi uma ==colônia de Portugal==: sua economia e sua política estavam subordinadas aos interesses da metrópole.

O ==pacto colonial== garantia isso:
- o comércio tinha **restrições**;
- a colônia tinha pouca **autonomia**;
- as riquezas produzidas aqui beneficiavam principalmente **Portugal**.

Com o tempo, **comerciantes**, **proprietários de terras** e outros grupos passaram a questionar essas limitações. Essa ==insatisfação== ajudou a surgir ideias favoráveis à independência.$txt$
WHERE md5(content) = 'db388f50fd3dfddf287cb51e2a799d35';

UPDATE unit_contents SET updated_date_at = NOW(),
    hint = '**Para lembrar:** ideias de ==liberdade== vindas dos EUA e da França inspiraram revoltas como a ==Inconfidência Mineira== e a ==Conjuração Baiana==.',
    content = $txt$A independência do Brasil foi influenciada por movimentos de outras partes do mundo:
- a **Independência dos Estados Unidos** (1776);
- a **Revolução Francesa** (1789).

Eles espalharam ideias de ==liberdade, igualdade e autonomia==, que circulavam por meio de livros, viajantes e debates.

Essas ideias inspiraram revoltas contra o domínio português:
- a ==Inconfidência Mineira== (1789), em Minas Gerais, contra os altos impostos sobre o ouro. Seu participante mais conhecido, **Tiradentes**, foi executado em 1792;
- a ==Conjuração Baiana== (1798), em Salvador, que reuniu **alfaiates, soldados e escravizados**, muitos deles negros e pardos, e defendia também o **fim da escravidão**;
- a **Revolução Pernambucana** (1817), que chegou a proclamar um governo próprio.

> 💡 **Curiosidade:** a Conjuração Baiana também é chamada de **Revolta dos Alfaiates**. Os quatro condenados à morte eram homens negros e pardos das camadas populares.$txt$
WHERE md5(content) = '966823883f5e27741cc4ebcbdeb382ec';

-- Antes repetia o evento "Chegada da Família Real". Fica só o que importa para a independência.
UPDATE unit_contents SET updated_date_at = NOW(),
    hint = '**Para lembrar:** em ==1815==, o Brasil virou ==Reino Unido a Portugal e Algarves== e deixou de ser colônia.',
    content = $txt$A chegada da família real, em **1808**, trouxe a abertura dos portos e a criação de instituições, como você viu no evento anterior.

O passo mais importante para a independência veio depois:

> 💡 **Marco importante:** em ==1815==, o Brasil foi elevado à categoria de **Reino Unido a Portugal e Algarves**, deixando de ser colônia.

Com isso, o Brasil:
- ganhou **importância** dentro do Império Português;
- passou a ter mais **liberdade econômica**;
- ganhou mais **participação** nas decisões políticas.

As **elites locais**, acostumadas a essa autonomia, passaram a desejar ainda mais.$txt$
WHERE md5(content) = 'c8466142678f28e55144cf8fd8c9ecd6';

UPDATE unit_contents SET updated_date_at = NOW(),
    hint = '**Para lembrar:** em ==1821== Dom João VI voltou a Portugal, e as Cortes tentaram ==recolonizar o Brasil==.',
    content = $txt$Em **1820**, a **Revolução Liberal do Porto** mudou a política portuguesa. As **Cortes**, o parlamento de Portugal, exigiram a volta do rei.

O que aconteceu em seguida:
1. Em ==1821==, Dom João VI voltou a Portugal;
2. Seu filho, ==Dom Pedro==, ficou no Brasil como **príncipe regente**;
3. As Cortes passaram a tomar medidas para ==recolonizar o Brasil==, reduzindo sua autonomia.

Isso gerou **descontentamento** entre as elites brasileiras, que temiam perder os avanços conquistados, e criou um ambiente favorável à ==ruptura com Portugal==.$txt$
WHERE md5(content) = '6401abd1e3279815832b5f162c8f6b82';

-- ---------------------------------------------------------------------
-- Unidade 2: Os Conflitos e Decisões
-- ---------------------------------------------------------------------

UPDATE unit_contents SET updated_date_at = NOW(),
    hint = '**Para lembrar:** as Cortes queriam ==Dom Pedro em Portugal e o Brasil de volta à condição de colônia==.',
    content = $txt$As **Cortes portuguesas** passaram a exigir:
- que **Dom Pedro** voltasse a Portugal;
- que o Brasil voltasse à ==condição de colônia==.

Essas pressões ameaçavam as conquistas obtidas desde 1808 e geraram ==forte reação== no Brasil. Muitos grupos passaram a defender a **permanência de Dom Pedro**.

Ficava claro o conflito entre os **interesses de Portugal** e os **interesses das elites do Brasil**.$txt$
WHERE md5(content) = '421cf4f542ac88e20b05b2fdb2ee3e70';

UPDATE unit_contents SET updated_date_at = NOW(),
    hint = '**Para lembrar:** no ==Dia do Fico (9 de janeiro de 1822)==, Dom Pedro desobedeceu às Cortes e decidiu ficar no Brasil.',
    content = $txt$Em ==9 de janeiro de 1822==, Dom Pedro declarou que **permaneceria no Brasil**, contrariando as ordens das Cortes portuguesas.

Esse episódio ficou conhecido como o ==Dia do Fico==.

Por que foi tão importante:
- foi uma **desobediência aberta** à autoridade portuguesa;
- contou com o apoio de **grupos políticos e econômicos** brasileiros;
- **fortaleceu** o movimento pela autonomia do Brasil.

> 💡 **Curiosidade:** Dom Pedro tinha conselheiros importantes, como **José Bonifácio**, chamado de "Patriarca da Independência", e sua esposa, a princesa **Maria Leopoldina**, que apoiava a separação.$txt$
WHERE md5(content) = 'f8de487a7b4487c81be8b5d152ed5277';

UPDATE unit_contents SET updated_date_at = NOW(),
    hint = '**Para lembrar:** em ==7 de setembro de 1822==, às margens do Ipiranga, Dom Pedro declarou a independência.',
    content = $txt$Em ==7 de setembro de 1822==, Dom Pedro proclamou a **independência do Brasil** às margens do riacho **Ipiranga**, em São Paulo.

Esse momento ficou conhecido como o ==Grito do Ipiranga== e simboliza o nascimento do Brasil como **nação independente**.

Por trás do ato simbólico havia uma ==decisão política==: a separação de Portugal, que marcou o fim do domínio colonial.

> 💡 **Curiosidade:** dias antes, em 2 de setembro, **Maria Leopoldina** presidiu uma reunião do Conselho de Estado e enviou cartas a Dom Pedro defendendo o rompimento com Portugal.$txt$
WHERE md5(content) = '4ed82a3c7a301e712a910a3607abd656';

UPDATE unit_contents SET updated_date_at = NOW(),
    hint = '**Para lembrar:** a independência ==não foi pacífica==: houve guerra, como na Bahia (2 de julho de 1823), e Portugal só reconheceu em 1825.',
    content = $txt$A independência ==não aconteceu de forma imediata e tranquila== em todo o território.

Onde houve luta:
- na ==Bahia==, a independência só se completou em **2 de julho de 1823**, data comemorada até hoje no estado;
- o **Grão-Pará** só aderiu em **agosto de 1823**;
- também houve combates no **Maranhão**, no **Piauí** e na **Cisplatina**.

> ⚠️ **Importante:** na guerra da Bahia lutaram ==negros, indígenas e pessoas pobres==, muitos escravizados que esperavam ganhar a liberdade. Mulheres também se destacaram, como **Maria Quitéria**, que se disfarçou de homem para entrar no Exército.

Portugal só **reconheceu** a independência em ==1825==, depois que o Brasil aceitou pagar uma **indenização** de 2 milhões de libras.$txt$
WHERE md5(content) = 'eebbd4a529aa929307e94737e31ad775';

-- ---------------------------------------------------------------------
-- Unidade 3: O Brasil Independente
-- ---------------------------------------------------------------------

UPDATE unit_contents SET updated_date_at = NOW(),
    hint = '**Para lembrar:** o Brasil virou uma ==monarquia==; a Constituição de 1824 deu ao imperador o ==Poder Moderador==.',
    content = $txt$Após a independência, o Brasil se tornou uma ==monarquia==, com **Dom Pedro I** como imperador.

Em ==1824==, ele **outorgou** (impôs, sem votação) a primeira Constituição, que criou o ==Poder Moderador==:
- era **exclusivo do imperador**;
- permitia a ele interferir nos outros poderes.

O governo passou a ser administrado **internamente**, sem submissão a Portugal. Mas muitas práticas e instituições continuaram **semelhantes às do período colonial**.

Ou seja, a independência trouxe ==mudanças==, mas também manteve ==continuidades==.$txt$
WHERE md5(content) = 'a8cf3344eb4702c6117cdc01b628b325';

UPDATE unit_contents SET updated_date_at = NOW(),
    hint = '**Para lembrar:** o novo país precisava ==organizar o governo e manter o território unido==, em meio a revoltas regionais.',
    content = $txt$O Brasil independente enfrentou vários **desafios**:
- **organizar** o governo e definir as leis;
- manter a ==unidade territorial==;
- lidar com as **desigualdades** herdadas do período colonial.

Também houve **conflitos regionais**. Em **1824**, por exemplo, a ==Confederação do Equador==, em Pernambuco e outras províncias do Nordeste, se revoltou contra o governo centralizado de Dom Pedro I.

Construir um país independente era um ==processo complexo==.$txt$
WHERE md5(content) = '61e8f6330da451ae8089216c0d8cd9d3';

UPDATE unit_contents SET updated_date_at = NOW(),
    hint = '**Para lembrar:** a independência ==manteve a escravidão==: a mudança política veio antes da mudança social.',
    content = $txt$Apesar da independência, o Brasil ==manteve a escravidão== como base da economia por **mais de 60 anos**.

Por que a escravidão continuou?
- as elites que lideraram a independência eram, em grande parte, **proprietárias de escravizados**;
- a economia dependia do trabalho forçado, principalmente na **agricultura**;
- as elites tinham ==medo de uma revolta escrava==, como a que tornou o **Haiti** independente em 1804.

> ⚠️ **Importante:** a independência foi uma mudança **política**. A transformação **social** foi muito mais lenta, e os africanos escravizados e seus descendentes continuaram lutando pela liberdade.$txt$
WHERE md5(content) = 'e15aee567cd1de4a10f5aa88512c3775';

UPDATE unit_contents SET updated_date_at = NOW(),
    hint = '**Para lembrar:** a formação do Brasil foi ==gradual e cheia de contradições==: autonomia política, mas desigualdades que continuaram.',
    content = $txt$A independência marcou o início de uma **nova etapa** na história do Brasil.

O que ela trouxe:
- maior ==autonomia política e econômica==;
- a formação de um **Estado brasileiro**.

O que continuou:
- **desigualdades** sociais;
- a **escravidão**;
- a concentração de **terras e poder** nas mãos de poucos.

A formação do Brasil foi um processo ==gradual e cheio de contradições==. Esses elementos ajudam a compreender a realidade do país até hoje.$txt$
WHERE md5(content) = '4e6207bf4cfef2ba7f00b50c7af78e7b';


-- ---------------------------------------------------------------------
-- Exercícios de fixação: dica (pista) e explicação da resposta
-- ---------------------------------------------------------------------

UPDATE questions q SET updated_date_at = NOW(), hint = v.hint, explanation = v.explanation
FROM (VALUES
    ('Em 1815, o Brasil foi elevado à categoria de ___________, deixando de ser colônia.',
     'O Brasil passou a ter o mesmo nível de Portugal: deixou de ser colônia e virou um...',
     'Em 1815, o Brasil foi elevado a Reino Unido a Portugal e Algarves, o que aumentou sua autonomia.'),
    ('Por que o Brasil começou a desejar maior autonomia em relação a Portugal?',
     'Lembre-se do pacto colonial e de quem ficava com as riquezas produzidas aqui.',
     'O pacto colonial restringia o comércio e garantia que as riquezas beneficiassem Portugal, o que gerou insatisfação.'),
    ('Qual fator internacional influenciou a independência do Brasil?',
     'Pense na Independência dos Estados Unidos e na Revolução Francesa.',
     'Essas revoluções espalharam ideias de liberdade, igualdade e autonomia, que inspiraram movimentos no Brasil.'),
    ('Por que as elites brasileiras apoiaram a permanência de Dom Pedro?',
     'O que as Cortes portuguesas queriam fazer com o Brasil?',
     'As Cortes queriam recolonizar o Brasil. Com Dom Pedro aqui, as elites esperavam manter a autonomia conquistada desde 1808.'),
    ('O que foi o Dia do Fico?',
     'O nome vem da palavra que Dom Pedro disse ao desobedecer às Cortes.',
     'Em 9 de janeiro de 1822, Dom Pedro decidiu ficar no Brasil, contrariando as ordens das Cortes portuguesas.'),
    ('Qual foi o marco da independência do Brasil?',
     'Aconteceu em 7 de setembro de 1822, às margens de um riacho em São Paulo.',
     'O Grito do Ipiranga, em 7 de setembro de 1822, simboliza a separação do Brasil de Portugal.'),
    ('O que aconteceu com as desigualdades sociais após a independência?',
     'A independência mudou o governo. E a vida da maioria da população, mudou também?',
     'A independência foi uma mudança política: desigualdades e escravidão continuaram existindo por muito tempo.'),
    ('Qual foi o sistema de governo adotado após a independência?',
     'Dom Pedro I se tornou imperador.',
     'O Brasil virou uma monarquia, o Império do Brasil, com Dom Pedro I como imperador.'),
    ('Qual característica marcou o Brasil independente?',
     'Lembre-se do que a independência não mudou na economia.',
     'A escravidão continuou sendo a base da economia por mais de 60 anos depois da independência.')
) AS v(statement, hint, explanation)
WHERE q.statement = v.statement
  AND q.hint IS NULL
  AND q.activity_id IN (
      SELECT a.id FROM activities a
      JOIN units u ON u.id = a.unit_id
      JOIN history_events e ON e.id = u.history_event_id
      WHERE e.name = 'Independência do Brasil'
  );
