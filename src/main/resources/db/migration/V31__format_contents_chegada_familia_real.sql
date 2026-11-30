-- =====================================================================
-- V31: evento "Chegada da Família Real"
--  * as causas ("Por que a Corte Veio?") passam a ser a 1ª unidade (P22);
--  * páginas da unidade "A Corte no Brasil" que repetiam a unidade
--    "Transformações no Brasil" ganharam foco próprio (P22);
--  * texto em blocos, com tópicos e ==destaques== (P02);
--  * "Para lembrar" no campo hint (P42);
--  * marcos ausentes: partida em 1807, Salvador e Rio em 1808, tratados
--    de 1810, Jardim Botânico, Missão Artística Francesa, volta de
--    D. João VI em 1821 (P15);
--  * africanos escravizados e indígenas (guerra aos Botocudos) (P24);
--  * dicas e explicações nos exercícios de fixação.
--
-- Cada página só é atualizada se o texto ainda for o original (md5).
-- =====================================================================

-- ---------------------------------------------------------------------
-- Ordem das unidades: primeiro as causas, depois a chegada.
-- Só troca se as duas ainda estiverem na ordem original.
-- ---------------------------------------------------------------------

UPDATE units u SET updated_date_at = NOW(),
    order_index = CASE u.title WHEN 'Por que a Corte Veio?' THEN 1 WHEN 'A Corte no Brasil' THEN 2 END
WHERE u.title IN ('Por que a Corte Veio?', 'A Corte no Brasil')
  AND u.history_event_id = (SELECT id FROM history_events WHERE name = 'Chegada da Família Real' LIMIT 1)
  AND (SELECT count(*) FROM units x
       WHERE x.history_event_id = u.history_event_id
         AND ((x.title = 'A Corte no Brasil' AND x.order_index = 1)
           OR (x.title = 'Por que a Corte Veio?' AND x.order_index = 2))) = 2;

-- ---------------------------------------------------------------------
-- Unidade: Por que a Corte Veio?
-- ---------------------------------------------------------------------

UPDATE unit_contents SET updated_date_at = NOW(),
    hint = '**Para lembrar:** Portugal, aliado da Inglaterra, ==não aderiu ao Bloqueio Continental== de Napoleão e por isso foi invadido.',
    content = $txt$No início do século XIX, a Europa vivia as ==Guerras Napoleônicas==, lideradas por **Napoleão Bonaparte**, imperador da França.

O que Napoleão queria:
- **expandir** o poder da França;
- **enfraquecer** a Inglaterra, sua maior rival.

Para isso, criou o ==Bloqueio Continental== (1806): os países europeus estavam proibidos de fazer comércio com a Inglaterra.

**Portugal**, aliado dos ingleses, **não aderiu** ao bloqueio. A resposta de Napoleão foi a **invasão** do território português.

> 💡 **Curiosidade:** um conflito na Europa mudou a história do Brasil. Decisões tomadas lá podiam afetar territórios muito distantes.$txt$
WHERE md5(content) = 'de26a77e112e2f42c59c6e96482c87c1';

UPDATE unit_contents SET updated_date_at = NOW(),
    hint = '**Para lembrar:** ficar em Portugal significava ==perder o trono==. Mudar a Corte para o Brasil permitiu continuar governando.',
    content = $txt$Com o avanço das tropas francesas, a família real portuguesa se viu ==ameaçada==. Permanecer em Portugal poderia significar a **perda do trono** e do controle do império.

A solução foi ==transferir a Corte para o Brasil==, onde estaria mais segura.

Por que a decisão foi estratégica:
- o governo português **continuou existindo**, sem se submeter à França;
- a Coroa **reforçou o controle** sobre sua colônia mais importante.

Em ==novembro de 1807==, poucos dias antes de os franceses chegarem a Lisboa, a Corte partiu rumo ao Brasil.$txt$
WHERE md5(content) = '8b2204692384965c3ed29d46c4076942';

UPDATE unit_contents SET updated_date_at = NOW(),
    hint = '**Para lembrar:** o Brasil era a ==colônia mais rica== de Portugal e ficava longe das tropas de Napoleão.',
    content = $txt$Por que o Brasil foi o destino escolhido?
- era a ==principal colônia portuguesa==, com recursos para sustentar a Corte;
- a **distância da Europa** oferecia segurança contra as tropas napoleônicas;
- tinha **produção agrícola** e estrutura para abrigar a administração.

Essa escolha mostra a ==importância do Brasil== dentro do império português naquele momento.$txt$
WHERE md5(content) = '0857392536c2b3dc1064830bf58031ab';

UPDATE unit_contents SET updated_date_at = NOW(),
    hint = '**Para lembrar:** a ==Inglaterra escoltou a Corte== e, em troca, ganhou vantagens no comércio com o Brasil.',
    content = $txt$A ==Inglaterra== teve papel fundamental na transferência da Corte: seus navios de guerra **escoltaram** a frota portuguesa na travessia do Atlântico.

O que os ingleses ganharam em troca:
- **vantagens comerciais**;
- **maior acesso** ao mercado brasileiro;
- mais **influência econômica** sobre Portugal.

Assim, a viagem não só garantiu a segurança da família real, mas também reforçou uma ==aliança política e econômica== que marcaria os anos seguintes.$txt$
WHERE md5(content) = '78ee7f0349d8ef6d775a5414e1881fed';

-- ---------------------------------------------------------------------
-- Unidade: A Corte no Brasil
-- ---------------------------------------------------------------------

-- Antes repetia a "ameaça de invasão". Agora mostra a viagem e o que ela significou.
UPDATE unit_contents SET updated_date_at = NOW(),
    hint = '**Para lembrar:** pela primeira vez, ==uma metrópole passou a ser governada a partir da sua colônia==.',
    content = $txt$A família real veio liderada pelo ==príncipe regente Dom João==, que só se tornaria **Dom João VI** em **1816**.

Como foi a viagem:
- a frota partiu de Lisboa no fim de **1807**;
- trouxe **milhares de pessoas**: nobres, funcionários, criados e a família real;
- vieram também documentos, objetos e ==toda a estrutura do governo==.

Foi uma decisão **inédita na história**: uma metrópole passou a ser governada a partir da sua colônia. O Brasil deixou de ser apenas um território explorado e ganhou ==importância política== dentro do império.$txt$
WHERE md5(content) = '4051b54cbde15eb5d69702b490c92f6d';

UPDATE unit_contents SET updated_date_at = NOW(),
    hint = '**Para lembrar:** a Corte passou por ==Salvador== e se instalou no ==Rio de Janeiro (1808)==, que virou o centro do império.',
    content = $txt$A família real chegou ao Brasil em **janeiro de 1808**:
1. Desembarcou primeiro em ==Salvador==;
2. Em **março de 1808**, instalou-se no ==Rio de Janeiro==.

O Rio passou a ser o **centro político e administrativo** do Império Português:
- casas foram tomadas para abrigar os nobres;
- ruas foram reorganizadas;
- novos espaços administrativos foram criados.

> 💡 **Curiosidade:** as casas escolhidas para os nobres eram marcadas com as letras **P.R.** (Príncipe Regente). Os moradores, obrigados a sair, diziam que significavam ==Ponha-se na Rua==.$txt$
WHERE md5(content) = '03762b9b336e9dfcdcc49b5b75810819';

-- Antes repetia "Abertura dos portos" e "Criação de instituições". Agora mostra quem vivia na cidade.
UPDATE unit_contents SET updated_date_at = NOW(),
    title = 'Quem vivia no Rio de Janeiro',
    hint = '**Para lembrar:** a cidade que recebeu a Corte era ==movida pelo trabalho de africanos escravizados==.',
    content = $txt$Quando a Corte chegou, o Rio de Janeiro já era uma cidade movimentada, e grande parte da população era formada por ==africanos escravizados e seus descendentes==.

Eles faziam quase todo o trabalho da cidade:
- carregavam **mercadorias** e pessoas;
- vendiam **alimentos** nas ruas;
- trabalhavam como **artesãos**, barbeiros e cozinheiros.

Com a chegada da Corte, a população **cresceu** e a procura por trabalhadores também. O ==tráfico de africanos escravizados aumentou== nesse período.

> ⚠️ **Importante:** mesmo escravizadas, essas pessoas criaram formas de **resistência**: fugas, irmandades religiosas, festas e a preservação de suas tradições.$txt$
WHERE md5(content) = '5936261ae14002f725294cff2c7cade6';

UPDATE unit_contents SET updated_date_at = NOW(),
    hint = '**Para lembrar:** com a Corte aqui, o Brasil ==deixou de ser só colônia== e virou o centro do Império Português.',
    content = $txt$A presença da família real transformou o Brasil de colônia em ==centro do Império Português==.

O que mudou no papel do Brasil:
- ganhou **status político e econômico**;
- passou a participar das **decisões** do império;
- deixou de ser apenas **fornecedor de recursos**.

As ==elites locais== também cresceram e passaram a ter mais participação política e econômica, influenciando os rumos do território.$txt$
WHERE md5(content) = '12d9d5e7bdcb5af49b418108b98c6ecb';

-- ---------------------------------------------------------------------
-- Unidade: Transformações no Brasil
-- ---------------------------------------------------------------------

UPDATE unit_contents SET updated_date_at = NOW(),
    hint = '**Para lembrar:** a ==abertura dos portos (1808)== acabou com a obrigação de comerciar só com Portugal.',
    content = $txt$Uma das primeiras medidas de Dom João, ainda em Salvador, foi a ==abertura dos portos às nações amigas==, em **1808**.

O que mudou:
- o Brasil passou a fazer **comércio direto** com outros países, especialmente a **Inglaterra**;
- acabou o ==pacto colonial==, que obrigava o Brasil a negociar apenas com Portugal;
- aumentaram a **circulação de mercadorias** e as atividades comerciais.

> 💡 **Curiosidade:** em **1810**, tratados com a Inglaterra deram aos produtos ingleses ==impostos mais baixos== até do que os produtos portugueses.$txt$
WHERE md5(content) = 'c9c24c7040aba5a9b4d865353b389407';

UPDATE unit_contents SET updated_date_at = NOW(),
    hint = '**Para lembrar:** a Corte criou ==Banco do Brasil, Imprensa Régia, Biblioteca Real e Jardim Botânico==.',
    content = $txt$Durante a permanência da Corte, foram criadas várias ==instituições== importantes:
- o **Banco do Brasil** (1808);
- a **Imprensa Régia** (1808), que permitiu imprimir livros e jornais no Brasil, antes proibidos;
- a **Biblioteca Real**, origem da atual Biblioteca Nacional;
- o **Jardim Botânico** do Rio de Janeiro;
- **escolas** de medicina e academias militares.

Essas instituições fortaleceram a **organização do território** e ampliaram o ==acesso à informação e ao conhecimento==.$txt$
WHERE md5(content) = 'b6b48dd9b4faa422fbfcbc1654135d11';

UPDATE unit_contents SET updated_date_at = NOW(),
    hint = '**Para lembrar:** o Rio cresceu e se modernizou, mas ==as desigualdades aumentaram==: os benefícios não chegaram a todos.',
    content = $txt$A chegada da família real trouxe mudanças para a sociedade, especialmente no **Rio de Janeiro**:
- **crescimento** da população;
- **transformação urbana**;
- mais **circulação de ideias** e produtos.

> 💡 **Curiosidade:** em **1816** chegou a **Missão Artística Francesa**. O pintor **Jean-Baptiste Debret** retratou o cotidiano da cidade, inclusive o trabalho dos escravizados.

Mas os benefícios ==não foram distribuídos de forma igual==. Enquanto alguns grupos enriqueceram, a maioria continuou enfrentando dificuldades.

> ⚠️ **Importante:** em 1808, Dom João declarou **guerra aos Botocudos**, indígenas de Minas Gerais e do Espírito Santo que ==resistiam à ocupação de suas terras==.$txt$
WHERE md5(content) = 'bd810fc304663abb139aab912038cc8c';

UPDATE unit_contents SET updated_date_at = NOW(),
    hint = '**Para lembrar:** a autonomia ganha com a Corte ajudou a levar à ==Independência, em 1822==.',
    content = $txt$As transformações do período da Corte ajudaram a abrir o caminho para a ==independência==.

Os passos até lá:
1. **1808**: a Corte chega e o Brasil ganha **autonomia** e estruturas de governo;
2. **1815**: o Brasil é elevado a ==Reino Unido a Portugal e Algarves==;
3. **1821**: Dom João VI **volta a Portugal**, deixando o filho, Dom Pedro, no Brasil;
4. **1822**: o Brasil se torna ==independente==.

As **elites locais**, acostumadas à nova autonomia, não aceitavam voltar a ser colônia. Assim, a presença da Corte foi um passo importante na construção do país como nação independente.$txt$
WHERE md5(content) = 'e01f19878d75da7bfcf4c80ef1d140a5';


-- ---------------------------------------------------------------------
-- Exercícios de fixação: dica (pista) e explicação da resposta
-- ---------------------------------------------------------------------

UPDATE questions q SET updated_date_at = NOW(), hint = v.hint, explanation = v.explanation
FROM (VALUES
    ('Qual foi a sequência correta dos acontecimentos?',
     'Primeiro veio a causa, depois a reação da Corte e, por fim, o destino.',
     'Napoleão invadiu Portugal, a Corte fugiu e então chegou ao Brasil, em 1808.'),
    ('Qual evento europeu levou à vinda da Corte ao Brasil?',
     'Lembre-se do imperador francês que queria enfraquecer a Inglaterra.',
     'As Guerras Napoleônicas levaram à invasão de Portugal, que se recusou a aderir ao Bloqueio Continental.'),
    ('O que aconteceu com Portugal nesse período?',
     'Portugal não aderiu ao Bloqueio Continental. Qual foi a resposta de Napoleão?',
     'Por não aderir ao Bloqueio Continental, Portugal foi invadido pelas tropas de Napoleão.'),
    ('Qual foi uma consequência da chegada da Corte ao Brasil?',
     'A Corte trouxe toda a estrutura do governo para cá.',
     'Com a Corte, o Brasil recebeu a estrutura do governo e passou por mudanças administrativas, tornando-se o centro do império.'),
    ('Qual cidade se tornou o centro político do Império?',
     'A Corte passou por Salvador, mas se instalou em outra cidade em março de 1808.',
     'A Corte se instalou no Rio de Janeiro, que virou o centro político e administrativo do Império Português.'),
    ('Por que a família real portuguesa veio para o Brasil?',
     'Pense no exército que invadiu Portugal em 1807.',
     'A família real veio para o Brasil para fugir das tropas de Napoleão e continuar governando o império.'),
    ('Qual impacto ocorreu com a chegada da Corte?',
     'Lembre-se das instituições criadas, como o Banco do Brasil e a Imprensa Régia.',
     'A Corte criou instituições e órgãos de governo, o que trouxe desenvolvimento administrativo ao Brasil.'),
    ('O que a abertura dos portos permitiu?',
     'Antes, o Brasil só podia negociar com Portugal. O que mudou?',
     'A abertura dos portos (1808) permitiu o comércio direto com outros países, especialmente a Inglaterra.'),
    ('Qual foi uma mudança importante após a chegada da Corte?',
     'Foi uma das primeiras medidas de Dom João, ainda em Salvador.',
     'A abertura dos portos às nações amigas, em 1808, acabou com o pacto colonial.')
) AS v(statement, hint, explanation)
WHERE q.statement = v.statement
  AND q.hint IS NULL
  AND q.activity_id IN (
      SELECT a.id FROM activities a
      JOIN units u ON u.id = a.unit_id
      JOIN history_events e ON e.id = u.history_event_id
      WHERE e.name = 'Chegada da Família Real'
  );
