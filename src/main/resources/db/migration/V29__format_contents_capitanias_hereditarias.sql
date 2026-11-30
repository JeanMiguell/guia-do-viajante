-- =====================================================================
-- V29: evento "Capitanias Hereditárias"
--  * texto em blocos, com tópicos e ==destaques== (P02);
--  * "Para lembrar" no campo hint, revelado ao tocar na imagem (P42);
--  * marcos ausentes: Tordesilhas, 15 lotes / 12 donatários, Tomé de Sousa,
--    fundação de Salvador e fim das capitanias em 1759 (P15);
--  * indígenas e africanos como sujeitos históricos (P24);
--  * páginas que repetiam o mesmo assunto ganharam foco próprio (P22);
--  * dicas e explicações nos exercícios de fixação.
--
-- Cada página só é atualizada se o texto ainda for o original (md5),
-- para não sobrescrever edições feitas por professores.
-- =====================================================================

-- ---------------------------------------------------------------------
-- Unidade 1: Organizando o Território
-- ---------------------------------------------------------------------

UPDATE unit_contents SET updated_date_at = NOW(),
    hint = '**Para lembrar:** Portugal precisava ==ocupar a terra para não perdê-la==, mas não tinha dinheiro nem gente suficiente para fazer isso sozinho.',
    content = $txt$Após a chegada dos portugueses, a Coroa percebeu que precisava ==garantir a posse da terra== e iniciar uma ocupação mais efetiva.

Os desafios eram grandes:
- o território era **extenso** e pouco conhecido pelos europeus;
- havia ameaça de **invasões** de outros países, como **França e Espanha**;
- Portugal **não tinha recursos financeiros e humanos** suficientes para administrar sozinho toda a região.

Era preciso encontrar uma forma de organizar o território que permitisse a **ocupação gradual**, a **exploração econômica** e a **defesa** da colônia, reduzindo os custos da Coroa.

> ⚠️ **Importante:** essas terras não estavam vazias. Nelas viviam ==milhões de indígenas==, de povos como **Tupinambá**, **Tupiniquim** e **Aimoré**, que tinham seus próprios territórios e formas de organização.$txt$
WHERE md5(content) = '671a4c50cdd825e31ea3ad3357e0f4fb';

UPDATE unit_contents SET updated_date_at = NOW(),
    hint = '**Para lembrar:** as capitanias eram ==faixas de terra do litoral até a linha de Tordesilhas==, e passavam de pai para filho.',
    content = $txt$Para facilitar a administração, a partir de **1534** o território foi dividido em grandes faixas de terra chamadas ==capitanias hereditárias==.

Como era a divisão:
- cerca de **15 lotes**, entregues a **12 donatários**;
- faixas longas, que iam do **litoral** até a linha do ==Tratado de Tordesilhas== (1494), acordo que dividia as terras entre Portugal e Espanha;
- o interior ainda era **desconhecido** pelos europeus.

**Por que "hereditárias"?** Porque o direito de administrar a capitania ==passava de pai para filho==.

Cada parte do território ficava sob responsabilidade de um administrador, o que permitia ocupar **várias regiões ao mesmo tempo**. Portugal já tinha usado esse modelo em **ilhas do Atlântico**, como a Madeira e os Açores.

Problemas que essa divisão criou:
- **dificuldade de comunicação** entre as capitanias;
- **desenvolvimento desigual** entre elas.$txt$
WHERE md5(content) = 'c3744acee50c9da7ce5c5a676618a913';

UPDATE unit_contents SET updated_date_at = NOW(),
    hint = '**Para lembrar:** o donatário ==administrava a capitania, mas a terra continuava sendo do rei==.',
    content = $txt$As capitanias foram entregues a homens chamados ==donatários==, escolhidos diretamente pelo **rei de Portugal**. Em geral, eram **nobres**, **militares** ou pessoas de confiança da Coroa.

O que o donatário recebia:
- o **direito de administrar** uma capitania;
- mas **não se tornava dono** da terra: o território continuava ==pertencendo ao rei==.

Cabia a ele:
- organizar o **povoamento**;
- incentivar a **produção econômica**;
- garantir a **defesa** da região.

Para isso, o donatário precisava **investir recursos próprios** em um território ainda pouco conhecido.$txt$
WHERE md5(content) = '2741edfc9ff144141d157d5f50a9b84a';

UPDATE unit_contents SET updated_date_at = NOW(),
    hint = '**Para lembrar:** as capitanias deviam ==ocupar, defender e produzir riqueza==, principalmente com a ==cana-de-açúcar==.',
    content = $txt$A criação das capitanias tinha três objetivos principais:
1. **Ocupar** o território;
2. **Defender** a terra contra invasões estrangeiras;
3. **Desenvolver a economia** da colônia.

Portugal esperava que os donatários investissem na **produção agrícola**, especialmente no cultivo da ==cana-de-açúcar==, produto muito valorizado na Europa.

Ao transferir parte da responsabilidade para os donatários, a Coroa ==reduzia seus próprios custos== com a colonização.

Esse modelo deu início a uma economia baseada na **agricultura** e voltada para a **exportação**.$txt$
WHERE md5(content) = '14d48c163b610ef7ca6e7a2bf09c5d2d';

-- Antes repetia as "dificuldades" (vistas na unidade 2). Agora mostra os indígenas como sujeitos.
UPDATE unit_contents SET updated_date_at = NOW(),
    title = 'Os povos indígenas diante da ocupação',
    hint = '**Para lembrar:** os indígenas ==resistiram à ocupação== das suas terras, e essa resistência foi um dos motivos do fracasso de várias capitanias.',
    content = $txt$A ocupação das capitanias aconteceu em terras que ==já pertenciam aos povos indígenas==. Eles não ficaram parados diante da chegada dos colonos.

Como os indígenas agiram:
- alguns povos fizeram **alianças** com os portugueses, trocando trabalho e alimentos por objetos;
- outros **resistiram** à tomada de suas terras e à escravização, atacando vilas e engenhos;
- muitos se **deslocaram para o interior**, longe do controle colonial.

Os **Aimoré**, por exemplo, ficaram conhecidos pela forte resistência nas capitanias de **Ilhéus** e **Porto Seguro**, que tiveram vilas e engenhos destruídos.

> ⚠️ **Importante:** muitos indígenas foram ==escravizados== para trabalhar nas plantações. As doenças trazidas pelos europeus também mataram milhares deles.$txt$
WHERE md5(content) = 'e7f828a6f03f538faba03a54bbdb1520';

-- ---------------------------------------------------------------------
-- Unidade 2: Como Funcionavam as Capitanias
-- ---------------------------------------------------------------------

UPDATE unit_contents SET updated_date_at = NOW(),
    hint = '**Para lembrar:** com as capitanias, a Coroa ==mantinha o controle sem pagar toda a colonização==.',
    content = $txt$O sistema de capitanias hereditárias foi oficialmente implantado em ==1534==, pelo rei **D. João III**, como uma tentativa de organizar e desenvolver a colônia.

Por que esse modelo?
- Portugal **não tinha recursos** para investir sozinho em toda a colonização;
- por isso, transferiu parte da responsabilidade aos **donatários**, que usavam ==seus próprios recursos==.

Com isso, a Coroa:
- **mantinha o controle** sobre o território;
- **não pagava todos os custos**;
- buscava acelerar o **povoamento** e a **exploração econômica**.$txt$
WHERE md5(content) = '8939e2883264d538be983109edb9ef51';

-- Antes repetia "A escolha dos donatários" (unidade 1). Agora traz exemplos reais.
UPDATE unit_contents SET updated_date_at = NOW(),
    title = 'Donatários na prática',
    hint = '**Para lembrar:** os donatários tinham ==autonomia, mas seguiam os interesses da Coroa==. Duarte Coelho e Martim Afonso de Sousa foram dois exemplos.',
    content = $txt$Os donatários tinham ==grande autonomia local==, mas **não eram independentes**: atuavam como **representantes do rei** e suas decisões deviam seguir os interesses da metrópole.

Dois exemplos conhecidos:
- **Duarte Coelho**, donatário de **Pernambuco**, investiu em ==engenhos de açúcar== e fundou a vila de **Olinda**;
- **Martim Afonso de Sousa**, donatário de **São Vicente**, onde fundou em **1532** a primeira vila portuguesa no Brasil.

As tarefas de um donatário:
- trazer **colonos**;
- organizar o **povoamento**;
- incentivar a **produção**;
- garantir a **defesa** do território.$txt$
WHERE md5(content) = '4a641be2080e8bd33a46fc4ebfe497de';

UPDATE unit_contents SET updated_date_at = NOW(),
    hint = '**Para lembrar:** as ==sesmarias== eram terras doadas para cultivo. Distribuí-las atraía colonos e espalhava a ocupação.',
    content = $txt$Os donatários tinham vários **direitos**:
- distribuir terras menores chamadas ==sesmarias==;
- **fundar vilas**;
- **explorar recursos** naturais;
- **cobrar** certos tributos.

Esses direitos serviam para **atrair colonos** e estimular o crescimento econômico das capitanias.

A distribuição de sesmarias, por exemplo, favorecia o surgimento de **propriedades agrícolas**, os futuros ==latifúndios==, e contribuía para a ocupação do território.$txt$
WHERE md5(content) = '0f43f6a1f4a03ab1c6da2fb3d414fefe';

UPDATE unit_contents SET updated_date_at = NOW(),
    hint = '**Para lembrar:** os deveres eram muitos e ==o dinheiro saía do bolso do donatário==, por isso tantos não conseguiram cumpri-los.',
    content = $txt$Além dos direitos, os donatários tinham **deveres** importantes:
- **proteger** o território contra invasões;
- **manter a ordem** local;
- **desenvolver** atividades econômicas.

Para cumprir tudo isso, precisavam ==investir recursos próprios==, o que tornava a tarefa difícil para muitos.

O sucesso da capitania dependia diretamente da **capacidade do donatário** de cumprir essas responsabilidades.$txt$
WHERE md5(content) = '9c4e4ad1f5729626ce71f1ccfc554250';

UPDATE unit_contents SET updated_date_at = NOW(),
    hint = '**Para lembrar:** a ==carta de doação== dava a capitania; o ==foral== dizia as regras (impostos, direitos e deveres).',
    content = $txt$O funcionamento das capitanias era definido por **documentos oficiais**:
- a ==carta de doação==, que concedia ao donatário o direito de administrar a capitania;
- o ==foral==, que estabelecia regras sobre **impostos**, **direitos** e **deveres**.

Esses documentos davam ao sistema uma **base legal**, mesmo sendo aplicado tão longe de Portugal. Eles também organizavam a vida econômica e social, definindo obrigações dos **administradores** e dos **colonos**.$txt$
WHERE md5(content) = '3a7964e461208cffdc0f9d7b1280caca';

UPDATE unit_contents SET updated_date_at = NOW(),
    hint = '**Para lembrar:** falta de recursos, isolamento, ==resistência indígena== e pouco apoio da Coroa travaram muitas capitanias.',
    content = $txt$Na prática, muitas capitanias enfrentaram dificuldades:
- **falta de recursos**;
- **isolamento** e grande distância de Portugal;
- ==resistência dos povos indígenas== à ocupação de suas terras;
- **ausência de apoio** constante da Coroa.

Essas dificuldades mostraram que o sistema **não funcionava da mesma forma** em todo o território. Algumas regiões permaneceram **pouco povoadas** por muito tempo, revelando os limites desse modelo de administração ==descentralizada==.$txt$
WHERE md5(content) = '8023596c608ee3a290601ef769bd056f';

-- ---------------------------------------------------------------------
-- Unidade 3: Resultados do Sistema
-- ---------------------------------------------------------------------

UPDATE unit_contents SET updated_date_at = NOW(),
    hint = '**Para lembrar:** só ==Pernambuco e São Vicente== prosperaram, com a cana-de-açúcar e o trabalho forçado de indígenas e africanos.',
    content = $txt$Apesar das dificuldades, algumas capitanias tiveram relativo sucesso, como ==Pernambuco== e ==São Vicente==.

O que ajudou essas capitanias:
- maior **organização administrativa**;
- mais **recursos** e melhor **planejamento**;
- desenvolvimento da produção de ==cana-de-açúcar== em **engenhos**.

Elas se tornaram importantes **centros econômicos** da colônia.

> ⚠️ **Importante:** a riqueza dos engenhos dependia do ==trabalho forçado==: primeiro de **indígenas** escravizados e, cada vez mais, de **africanos** trazidos à força pelo tráfico atlântico. Desde o início, essas pessoas resistiram com **fugas** e **revoltas**.$txt$
WHERE md5(content) = '216fefcf880c28cea2eb6245b10d741e';

UPDATE unit_contents SET updated_date_at = NOW(),
    hint = '**Para lembrar:** ==a maioria das capitanias fracassou==, o que mostrou que o modelo não funcionava em larga escala.',
    content = $txt$A ==maior parte== das capitanias hereditárias **não teve sucesso**.

O resultado foi:
- **abandono** de várias capitanias;
- algumas **nem chegaram a ser ocupadas** pelos donatários;
- regiões que continuaram **pouco povoadas** por décadas.

Isso mostrou que o modelo ==não era eficaz em larga escala==: depender só dos recursos de particulares não bastava para colonizar um território tão grande.$txt$
WHERE md5(content) = 'd6d421fc7c042c145ce388a268f4828c';

UPDATE unit_contents SET updated_date_at = NOW(),
    hint = '**Para lembrar:** em ==1549== surgiu o ==Governo-Geral==, com Tomé de Sousa e Salvador como primeira capital, para centralizar o poder.',
    content = $txt$Diante do fracasso de muitas capitanias, a Coroa decidiu ==centralizar a administração== da colônia.

Em ==1549==, foi criado o **Governo-Geral**:
- o primeiro governador-geral foi ==Tomé de Sousa==;
- ele fundou **Salvador**, a primeira capital do Brasil;
- com ele vieram os primeiros **jesuítas**, liderados por **Manuel da Nóbrega**.

O objetivo era **coordenar melhor** o território e garantir **maior controle** sobre a colônia.

> 💡 **Curiosidade:** as capitanias **não acabaram** em 1549. Elas continuaram existindo ao lado do Governo-Geral e foram sendo retomadas pela Coroa aos poucos.$txt$
WHERE md5(content) = '604d1e9b9614ed2a3ec2095803d28d53';

UPDATE unit_contents SET updated_date_at = NOW(),
    hint = '**Para lembrar:** mesmo com falhas, as capitanias ==iniciaram a ocupação== e a economia agrícola de exportação.',
    content = $txt$O sistema de capitanias teve um papel importante no **início da colonização**.

O que ele deixou:
- a ==ocupação inicial== do território, principalmente no **litoral**;
- o começo de atividades econômicas, como a **produção de açúcar**, ainda que de forma **desigual**;
- experiências que serviram de **base** para novas formas de administração da Coroa.$txt$
WHERE md5(content) = '5e608c318a71cefb6b151a9fa950e95f';

UPDATE unit_contents SET updated_date_at = NOW(),
    hint = '**Para lembrar:** as capitanias foram extintas em ==1759==, mas deixaram marcas na ocupação do litoral e na concentração de terras.',
    content = $txt$As capitanias hereditárias deixaram **marcas** na formação do Brasil:
- a ocupação começou pelo ==litoral==, onde até hoje vive grande parte da população;
- a distribuição de grandes terras (as sesmarias) ajudou a criar a ==concentração de terras== nas mãos de poucos;
- algumas divisões influenciaram a organização territorial e econômica do país.

O sistema só foi **extinto em 1759**, pelo **Marquês de Pombal**, ministro do rei de Portugal. Mesmo assim, seus impactos continuaram presentes na estrutura do país.$txt$
WHERE md5(content) = 'b6f37e85837302ec1f9c4260c126295f';


-- ---------------------------------------------------------------------
-- Exercícios de fixação: dica (pista) e explicação da resposta
-- ---------------------------------------------------------------------

UPDATE questions q SET updated_date_at = NOW(), hint = v.hint, explanation = v.explanation
FROM (VALUES
    ('Por que Portugal decidiu dividir o território brasileiro em capitanias?',
     'Lembre-se do que faltava a Portugal para cuidar sozinho de uma terra tão grande.',
     'A Coroa não tinha recursos financeiros e humanos para ocupar sozinha todo o território, então dividiu a tarefa com os donatários.'),
    ('Como a divisão em capitanias ajudava na administração do território?',
     'Pense no que acontece quando cada parte da terra tem um responsável diferente.',
     'Com um donatário para cada faixa de terra, várias regiões podiam ser ocupadas e administradas ao mesmo tempo.'),
    ('Qual era o principal objetivo da criação das capitanias hereditárias?',
     'Os objetivos eram três: um ligado à terra, um à segurança e um à economia.',
     'As capitanias deviam ocupar o território, defendê-lo de invasões e desenvolver a economia, principalmente com a cana-de-açúcar.'),
    ('Quem eram os donatários e qual era sua função?',
     'Eles eram escolhidos pelo rei e recebiam uma capitania para cuidar.',
     'Os donatários eram nobres, militares ou pessoas de confiança do rei, responsáveis por povoar, desenvolver e defender as capitanias.'),
    ('Qual era a relação entre os donatários e a Coroa portuguesa?',
     'O donatário administrava, mas quem era o verdadeiro dono da terra?',
     'Os donatários tinham o direito de administrar, mas a terra continuava pertencendo ao rei: eles agiam como representantes da Coroa.'),
    ('Por que o sucesso das capitanias dependia dos donatários?',
     'Pense em quem pagava os custos da colonização em cada capitania.',
     'A Coroa não financiava a colonização: o donatário precisava investir os próprios recursos e organizar tudo, por isso o resultado dependia dele.'),
    ('Por que a maioria das capitanias hereditárias fracassou?',
     'Relembre as dificuldades: dinheiro, distância, resistência indígena e apoio da Coroa.',
     'Muitos donatários não tinham recursos suficientes e enfrentaram isolamento, resistência indígena e falta de apoio da Coroa.'),
    ('O que levou à criação do Governo-Geral?',
     'O Governo-Geral foi uma resposta a um problema. Qual foi o resultado da maioria das capitanias?',
     'Como a maioria das capitanias fracassou, a Coroa decidiu centralizar o poder e criou o Governo-Geral em 1549.'),
    ('Qual foi uma consequência importante do sistema de capitanias?',
     'Mesmo com falhas, o que as capitanias conseguiram começar no território?',
     'As capitanias iniciaram a ocupação do território, principalmente do litoral, e a economia agrícola de exportação.')
) AS v(statement, hint, explanation)
WHERE q.statement = v.statement
  AND q.hint IS NULL
  AND q.activity_id IN (
      SELECT a.id FROM activities a
      JOIN units u ON u.id = a.unit_id
      JOIN history_events e ON e.id = u.history_event_id
      WHERE e.name = 'Capitanias Hereditárias'
  );
