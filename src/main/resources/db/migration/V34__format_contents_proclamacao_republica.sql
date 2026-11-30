-- =====================================================================
-- V34: evento "Proclamação da República"
--  * texto em blocos, com tópicos e ==destaques== (P02);
--  * "Para lembrar" no campo hint (P42);
--  * marcos ausentes: Guerra do Paraguai (1864-1870), Manifesto Republicano
--    (1870), Questão Religiosa e Questão Militar, separação entre Igreja e
--    Estado, voto feminino (1932) (P15);
--  * população negra e pobre na República: Voluntários da Pátria, Canudos,
--    Revolta da Chibata (P24);
--  * páginas que repetiam outras ganharam foco próprio (P22):
--    "O enfraquecimento da monarquia" -> Guerra do Paraguai;
--    "O crescimento do movimento republicano" -> quem eram os republicanos;
--  * dicas e explicações nos exercícios de fixação.
--
-- Cada página só é atualizada se o texto ainda for o original (md5).
-- =====================================================================

-- ---------------------------------------------------------------------
-- Unidade 1: Fim da Monarquia
-- ---------------------------------------------------------------------

UPDATE unit_contents SET updated_date_at = NOW(),
    hint = '**Para lembrar:** no fim do século XIX, militares, fazendeiros e setores urbanos ==deixaram de apoiar a monarquia de Dom Pedro II==.',
    content = $txt$No final do século XIX, o Brasil ainda era uma ==monarquia==, governada por **Dom Pedro II** desde 1840.

Apesar de avanços em áreas como **educação** e **infraestrutura**, como as ferrovias e o telégrafo, a monarquia começou a perder apoio.

Quem passou a criticar o regime:
- os **militares**;
- os **fazendeiros**;
- os **setores urbanos**, como profissionais liberais e comerciantes.

Para muitos, a monarquia ==não atendia mais às necessidades de modernização== do país.$txt$
WHERE md5(content) = '7a2881fcaf712097b28ee9c8bbb77cba';

UPDATE unit_contents SET updated_date_at = NOW(),
    hint = '**Para lembrar:** a monarquia brigou com ==a Igreja, o Exército e os fazendeiros==, que perderam os escravizados sem indenização.',
    content = $txt$A monarquia enfrentou uma série de ==crises políticas==:
1. **Questão Religiosa** (1872-1875): conflito com a **Igreja**, que terminou com bispos presos;
2. **Questão Militar**: militares punidos por criticar o governo na imprensa ficaram ==insatisfeitos==;
3. **Abolição (1888)**: muitos fazendeiros ficaram revoltados por ==não receber indenização== pelos escravizados libertados.

A soma dessas tensões criou um ambiente de **instabilidade**, e diferentes grupos passaram a defender a mudança do sistema de governo.

> 💡 **Curiosidade:** os fazendeiros que viraram republicanos depois da Lei Áurea ficaram conhecidos como "**republicanos de 14 de maio**", o dia seguinte à abolição.$txt$
WHERE md5(content) = 'ab9ed40917f02f92b81a1b0f18cb8a25';

-- Antes repetia "O Brasil no final do Império". Agora explica a guerra que fortaleceu o Exército.
UPDATE unit_contents SET updated_date_at = NOW(),
    title = 'A Guerra do Paraguai e o Exército',
    hint = '**Para lembrar:** depois da ==Guerra do Paraguai (1864-1870)==, o Exército saiu mais forte e passou a querer mais poder político.',
    content = $txt$Entre ==1864 e 1870==, o Brasil lutou na **Guerra do Paraguai**, aliado à Argentina e ao Uruguai na **Tríplice Aliança**. O Brasil saiu ==vitorioso==, mas a guerra teve um custo enorme em vidas e dinheiro.

Como a guerra mudou o Exército:
- ele ficou **maior e mais organizado**;
- os oficiais ganharam **prestígio**;
- passaram a querer ==mais participação nas decisões políticas==, que a monarquia não dava.

> ⚠️ **Importante:** muitos soldados eram **negros**, inclusive escravizados enviados para lutar com a promessa de liberdade, nos chamados **Voluntários da Pátria**. Depois da guerra, muitos militares passaram a ==rejeitar a escravidão==.

Com Dom Pedro II **idoso e doente**, e sem um sucessor que agradasse às elites, a monarquia ficou ainda mais fraca.$txt$
WHERE md5(content) = 'c7fdb15dd564c894d52e353a66d1b2f4';

UPDATE unit_contents SET updated_date_at = NOW(),
    hint = '**Para lembrar:** os republicanos queriam ==governantes eleitos== em vez de um imperador. O Manifesto Republicano é de ==1870==.',
    content = $txt$As ==ideias republicanas== defendiam:
- o **fim da monarquia**;
- um governo com ==representantes eleitos==, inclusive o chefe do governo;
- mais **autonomia** para as províncias.

Elas foram influenciadas pelo exemplo de outros países, como os **Estados Unidos**, e por movimentos brasileiros que buscavam mais participação política.

> 💡 **Curiosidade:** em ==1870== foi publicado o **Manifesto Republicano**, no Rio de Janeiro. Em **1873**, fazendeiros de café fundaram o **Partido Republicano Paulista**.

Com o tempo, o republicanismo passou a ser visto como uma alternativa ==mais moderna== para o país.$txt$
WHERE md5(content) = '9667b1fea0030397005038b9e3ff345f';

-- ---------------------------------------------------------------------
-- Unidade 2: O Movimento Republicano
-- ---------------------------------------------------------------------

-- Antes repetia "Ideias republicanas". Agora mostra quem eram os republicanos.
UPDATE unit_contents SET updated_date_at = NOW(),
    title = 'Quem eram os republicanos',
    hint = '**Para lembrar:** os republicanos eram ==militares, cafeicultores e grupos urbanos==, cada um com seus interesses.',
    content = $txt$O movimento republicano reuniu ==grupos diferentes==, cada um com seus interesses:
- **militares**, muitos influenciados pelo ==positivismo==, que defendia um governo forte e voltado ao progresso;
- **fazendeiros de café** de São Paulo, que queriam mais **autonomia** para as províncias e mais poder político;
- **profissionais urbanos**, como jornalistas, advogados e professores.

O que os unia era a ==insatisfação com a monarquia== e o desejo de reformas.

> 💡 **Curiosidade:** o lema "**Ordem e Progresso**", da bandeira brasileira, vem do positivismo.$txt$
WHERE md5(content) = '47a328c209f3fdef0909417c4fc981ea';

UPDATE unit_contents SET updated_date_at = NOW(),
    hint = '**Para lembrar:** os militares, insatisfeitos e organizados, foram ==decisivos para a queda da monarquia==.',
    content = $txt$Os ==militares== tiveram papel fundamental na Proclamação da República.

Por que estavam insatisfeitos?
- acreditavam que a monarquia **não valorizava** o Exército;
- reclamavam de **punições** e de não poder opinar sobre política;
- muitos oficiais jovens foram influenciados por professores republicanos, como **Benjamin Constant**.

Como tinham ==poder e organização==, os militares foram **decisivos** para a queda da monarquia.$txt$
WHERE md5(content) = '3f757d73c0cf30f7bece7bd205b5e25f';

UPDATE unit_contents SET updated_date_at = NOW(),
    hint = '**Para lembrar:** em ==15 de novembro de 1889==, o ==marechal Deodoro da Fonseca== proclamou a República, quase sem participação popular.',
    content = $txt$Em ==15 de novembro de 1889==, um movimento liderado pelo ==marechal Deodoro da Fonseca== proclamou a República no Brasil.

O que aconteceu:
1. Tropas do Exército se reuniram no Rio de Janeiro;
2. A monarquia foi **derrubada** sem grande resistência;
3. **Dom Pedro II** e sua família foram enviados para o ==exílio== na Europa.

A mudança foi conduzida por **militares e elites políticas**, sem grande participação popular.

> 💡 **Curiosidade:** o jornalista republicano Aristides Lobo escreveu que o povo assistiu a tudo "==bestializado==", sem entender o que estava acontecendo.$txt$
WHERE md5(content) = '0289386def817d8daf52139d4b5bece9';

UPDATE unit_contents SET updated_date_at = NOW(),
    hint = '**Para lembrar:** saíram o imperador e o Poder Moderador; entraram o ==presidente== e o ==federalismo==.',
    content = $txt$A Proclamação da República marcou a passagem de um sistema ==monárquico== para um sistema ==republicano==.

O que mudou:
- o **imperador** foi substituído por um **presidente**;
- acabou o ==Poder Moderador==;
- o país adotou o ==federalismo==: as províncias viraram **estados**, com mais autonomia.

Novas instituições foram criadas, mas nem todas as mudanças aconteceram de imediato, e ==muitos desafios surgiram== nesse processo.$txt$
WHERE md5(content) = '7bae07ad928832a4bf5c49460b6b2ddb';

-- ---------------------------------------------------------------------
-- Unidade 3: O Novo Regime
-- ---------------------------------------------------------------------

UPDATE unit_contents SET updated_date_at = NOW(),
    hint = '**Para lembrar:** a ==Constituição de 1891== criou a República presidencialista e federativa e ==separou a Igreja do Estado==.',
    content = $txt$Após a Proclamação, o Brasil se reorganizou politicamente. Em ==1891==, foi aprovada a **primeira Constituição da República**.

O que ela estabeleceu:
- a **separação dos três poderes**: Executivo, Legislativo e Judiciário;
- o ==presidencialismo==, com um presidente eleito;
- o **federalismo**, com mais autonomia para os estados;
- a ==separação entre Igreja e Estado==: o Brasil deixou de ter uma religião oficial.

Esse momento foi fundamental para **consolidar** a República.$txt$
WHERE md5(content) = 'a8a2412064495518afb5b4814e269590';

UPDATE unit_contents SET updated_date_at = NOW(),
    hint = '**Para lembrar:** os primeiros anos da República tiveram ==revoltas e conflitos==, como Canudos e a Revolta da Chibata.',
    content = $txt$A República enfrentou muitos **desafios** nos primeiros anos, período conhecido como ==República Velha== (1889-1930):
- **instabilidade política** e disputas entre grupos de poder;
- interesses **regionais** em conflito;
- **revoltas** em várias partes do país.

Alguns conflitos marcantes:
- ==Canudos== (1896-1897), na Bahia: uma comunidade de sertanejos pobres, liderada por **Antônio Conselheiro**, foi destruída pelo Exército;
- a ==Revolta da Chibata== (1910): marinheiros, a maioria negros, liderados por **João Cândido**, se rebelaram contra os ==castigos físicos== na Marinha.

> ⚠️ **Importante:** a mudança de regime ==não resolveu automaticamente== os problemas do país.$txt$
WHERE md5(content) = '9195222fc353fa0e784be6b19b685f51';

UPDATE unit_contents SET updated_date_at = NOW(),
    hint = '**Para lembrar:** na República Velha ==mulheres e analfabetos não votavam== e o voto era aberto, o que facilitava fraudes.',
    content = $txt$Mesmo com a República, a ==participação política era restrita== a uma pequena parte da população.

Quem **não podia votar**:
- ==mulheres==;
- ==analfabetos==, que eram a maioria da população;
- mendigos, soldados rasos e religiosos.

Além disso, o ==voto era aberto==: todos sabiam em quem a pessoa votou. Isso facilitava pressões dos coronéis, o chamado **voto de cabresto**, e fraudes.

> 💡 **Curiosidade:** as mulheres só conquistaram o direito de votar em ==1932==, e os analfabetos, em **1985**.$txt$
WHERE md5(content) = 'ac42773043632f1853b32c1154598dce';

UPDATE unit_contents SET updated_date_at = NOW(),
    hint = '**Para lembrar:** a República ==continua até hoje==, e muitas estruturas criadas em 1889-1891 ainda organizam o país.',
    content = $txt$A Proclamação da República mudou a ==forma de governo== do Brasil, e essa mudança influencia o país até hoje.

O que continua presente:
- o **presidente** como chefe de Estado e de governo;
- os **estados** com autonomia (federalismo);
- o **Estado laico**, separado da Igreja;
- símbolos como a **bandeira** com o lema "Ordem e Progresso".

Mesmo com desafios, a República marcou o início de uma ==nova fase== da história brasileira. Compreender esse processo ajuda a entender o funcionamento do **Brasil de hoje**.$txt$
WHERE md5(content) = '46dcdf601a395aa350fc3b3619afb759';


-- ---------------------------------------------------------------------
-- Exercícios de fixação: dica (pista) e explicação da resposta
-- ---------------------------------------------------------------------

UPDATE questions q SET updated_date_at = NOW(), hint = v.hint, explanation = v.explanation
FROM (VALUES
    ('Qual grupo social estava insatisfeito com a monarquia?',
     'Lembre-se do grupo que saiu fortalecido da Guerra do Paraguai.',
     'Os militares, fortalecidos pela Guerra do Paraguai e punidos na Questão Militar, ficaram insatisfeitos com a monarquia.'),
    ('Qual evento contribuiu para o desgaste da monarquia?',
     'O que deixou os fazendeiros revoltados em 1888?',
     'A abolição sem indenização afastou os fazendeiros, que deixaram de apoiar o imperador.'),
    ('Qual foi um fator que contribuiu para a queda da monarquia no Brasil?',
     'Pense nos grupos que deixaram de apoiar Dom Pedro II.',
     'A insatisfação de militares e elites, como os fazendeiros, enfraqueceu a monarquia.'),
    ('Qual grupo teve papel importante no movimento republicano?',
     'Quem liderou as tropas em 15 de novembro de 1889?',
     'Os militares, com poder e organização, foram decisivos: foi o marechal Deodoro quem proclamou a República.'),
    ('O que motivou o movimento republicano?',
     'O que militares, cafeicultores e grupos urbanos tinham em comum?',
     'Grupos diferentes se uniram pela insatisfação com a monarquia e pelo desejo de reformas.'),
    ('Quem liderou a Proclamação da República?',
     'Ele era marechal do Exército e se tornou o primeiro presidente do Brasil.',
     'O marechal Deodoro da Fonseca liderou o movimento de 15 de novembro de 1889 e foi o primeiro presidente.'),
    ('Com a República, o que substituiu o imperador como chefe de Estado?',
     'Na República, o chefe de Estado é eleito.',
     'Com a República, o imperador foi substituído por um presidente, e o Poder Moderador acabou.'),
    ('A participação política aumentou imediatamente após a República?',
     'Lembre-se de quem não podia votar na República Velha.',
     'Não: mulheres e analfabetos, a maioria da população, não votavam, e o voto aberto facilitava fraudes.'),
    ('Qual característica marcou o início da República no Brasil?',
     'Em 1891, o país ganhou um novo documento com as regras do Estado.',
     'A Constituição de 1891 organizou a República: presidencialismo, federalismo e separação entre Igreja e Estado.')
) AS v(statement, hint, explanation)
WHERE q.statement = v.statement
  AND q.hint IS NULL
  AND q.activity_id IN (
      SELECT a.id FROM activities a
      JOIN units u ON u.id = a.unit_id
      JOIN history_events e ON e.id = u.history_event_id
      WHERE e.name = 'Proclamação da República'
  );
