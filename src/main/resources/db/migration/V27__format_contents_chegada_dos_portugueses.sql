-- =====================================================================
-- V27: conteúdo do evento "Chegada dos Portugueses" com formatação
-- (tópicos, ==destaques==, **negrito** e caixas "Para lembrar").
--
-- Cada página só é atualizada se o texto ainda for exatamente o original
-- (comparação por md5), para não sobrescrever edições feitas por professores.
-- Sintaxe interpretada pelo componente RichContent do front.
-- =====================================================================

-- ---------------------------------------------------------------------
-- Unidade: As Grandes Navegações
-- ---------------------------------------------------------------------

UPDATE unit_contents SET updated_date_at = NOW(), content = $txt$No final do **século XV**, os reinos europeus buscavam novas rotas comerciais para chegar às **Índias**, região conhecida por suas ==especiarias==, como pimenta, cravo e canela.

Por que essas mercadorias eram tão caras?
- Eram **muito valorizadas** na Europa.
- Chegavam por rotas controladas por **comerciantes árabes e italianos**, o que encarecia bastante os produtos.

Diante disso, países como **Portugal e Espanha** passaram a investir em viagens marítimas para encontrar caminhos alternativos. Portugal destacou-se nesse processo ao:
- desenvolver técnicas de navegação;
- aperfeiçoar embarcações, como as caravelas;
- formar navegadores experientes.

> 💡 **Para lembrar:** esse período ficou conhecido como ==Expansão Marítima== e marcou uma nova fase na história mundial, com a ampliação do contato entre diferentes continentes.$txt$
WHERE md5(content) = '373e7065642e3df0385c001039a9ad91';

UPDATE unit_contents SET updated_date_at = NOW(), content = $txt$No ano de **1500**, o rei de Portugal organizou uma grande expedição com destino às Índias, comandada por ==Pedro Álvares Cabral==.

Como era a frota:
- **13 embarcações**;
- cerca de **1500 homens**, entre marinheiros, soldados, religiosos e funcionários da Coroa.

A viagem tinha como objetivo principal ==estabelecer relações comerciais com o Oriente==. Durante o percurso pelo oceano Atlântico, a frota seguiu uma rota mais afastada da costa africana, estratégia que ajudava a aproveitar melhor os ventos e as correntes marítimas.

> 💡 **Para lembrar:** foi nesse contexto que, em ==22 de abril de 1500==, os navegadores avistaram as terras que mais tarde fariam parte do território brasileiro.$txt$
WHERE md5(content) = '05c34ce088753252b6b7090368ce63ff';

UPDATE unit_contents SET updated_date_at = NOW(), content = $txt$Ao chegarem ao território que hoje conhecemos como Brasil, os portugueses encontraram ==povos indígenas== que já habitavam a região **há milhares de anos**. Esses povos tinham culturas próprias, com línguas, costumes e formas de organização social distintas.

Como foi o primeiro contato:
- marcado pela **curiosidade mútua**;
- houve **troca de objetos**, como espelhos, miçangas e utensílios.

Esse momento foi registrado por ==Pero Vaz de Caminha==, escrivão da frota, em uma **carta enviada ao rei de Portugal**.

> 💡 **Para lembrar:** na carta, Caminha descreveu a terra, a natureza e os habitantes locais. Ela é um dos primeiros relatos escritos sobre o território brasileiro.$txt$
WHERE md5(content) = '8eba0c7c7ff6219099ba0991b1dba634';

UPDATE unit_contents SET updated_date_at = NOW(), content = $txt$Após o contato inicial, os portugueses realizaram uma cerimônia para marcar a **posse da terra** em nome da Coroa portuguesa. Foi celebrada uma ==missa==, considerada um marco simbólico da ocupação.

Os nomes da nova terra:
1. **Ilha de Vera Cruz**, o primeiro nome;
2. **Terra de Santa Cruz**, logo depois;
3. **Brasil**, nome associado ao ==pau-brasil==, árvore abundante no litoral e muito valorizada por sua tinta avermelhada.

> 💡 **Para lembrar:** esse momento marcou o início da presença portuguesa no território e abriu caminho para a **colonização**, que traria profundas transformações para os povos que aqui viviam.$txt$
WHERE md5(content) = '252af169985a3275667636acc25cefcd';

-- ---------------------------------------------------------------------
-- Unidade: A Jornada até o Brasil
-- ---------------------------------------------------------------------

UPDATE unit_contents SET updated_date_at = NOW(), content = $txt$A viagem liderada por **Pedro Álvares Cabral** não aconteceu de forma improvisada: ela foi ==cuidadosamente planejada== pela Coroa portuguesa, que já tinha experiência em navegações pelo oceano Atlântico.

Os portugueses usavam conhecimentos acumulados ao longo de décadas:
- mapas;
- rotas marítimas;
- técnicas de navegação.

> 💡 **Para lembrar:** havia um grande **interesse econômico** por trás da expedição. O objetivo principal era ==alcançar as Índias== e estabelecer relações comerciais lucrativas.$txt$
WHERE md5(content) = '13bd784c36a35ecb24b433c142398427';

UPDATE unit_contents SET updated_date_at = NOW(), content = $txt$Durante a viagem, os navegadores **não seguiram uma linha reta** até as Índias. Eles usaram uma estratégia chamada ==volta do mar==.

Como funcionava a volta do mar:
- a frota se **afastava da costa africana**;
- assim, aproveitava melhor os **ventos e as correntes marítimas**;
- a navegação ficava **mais rápida e segura**.

> 💡 **Para lembrar:** foi ao seguir essa rota que a frota acabou chegando ao território que hoje corresponde ao **Brasil**.$txt$
WHERE md5(content) = '5d0f74e0b3222bd731e851fdb2c4ff08';

UPDATE unit_contents SET updated_date_at = NOW(), content = $txt$Os portugueses usavam diversos instrumentos para se orientar no mar. Eles ajudavam a determinar a **direção** e a **localização** das embarcações:
- a ==bússola==;
- o ==astrolábio==;
- mapas chamados de ==cartas náuticas==.

Além disso, a frota de Cabral tinha principalmente **naus**, navios grandes para carga na rota das Índias, e algumas **caravelas**, mais leves, usadas para exploração.

> 💡 **Para lembrar:** essas inovações foram essenciais para o sucesso das grandes navegações.$txt$
WHERE md5(content) = 'e39d2b281a5e1ef9dca9cc75d5ab327b';

UPDATE unit_contents SET updated_date_at = NOW(), content = $txt$Ao avistar terra em **1500**, os portugueses não tinham certeza do que haviam encontrado.

O que eles pensaram:
1. Primeiro, acreditaram tratar-se de uma ==ilha==.
2. Com o tempo, perceberam que era uma **nova terra**, ainda desconhecida pelos europeus.

> 💡 **Para lembrar:** a chegada foi registrada e comunicada ao rei de Portugal, marcando oficialmente o descobrimento ==sob a perspectiva europeia==, já que os povos indígenas viviam aqui havia milhares de anos.$txt$
WHERE md5(content) = '39e25ace2b22b9f0cac0110a0fdcd00e';

-- ---------------------------------------------------------------------
-- Unidade: Impactos da Chegada
-- ---------------------------------------------------------------------

UPDATE unit_contents SET updated_date_at = NOW(), content = $txt$Uma das principais causas das grandes navegações foi o ==interesse econômico==.

Os europeus buscavam novas rotas comerciais para obter **especiarias** e outros produtos valiosos **diretamente das fontes produtoras**. Isso:
- **reduziria os custos**;
- **aumentaria os lucros**;
- fortaleceria o poder econômico dos reinos europeus.$txt$
WHERE md5(content) = 'c94c8794f09282a8322e4ffb38c607b4';

UPDATE unit_contents SET updated_date_at = NOW(), content = $txt$Além dos interesses econômicos, havia também motivações **políticas** e **religiosas**:
- **Políticas:** os reis europeus queriam ==expandir seus territórios== e aumentar seu poder.
- **Religiosas:** havia o desejo de ==espalhar a religião cristã== para outros povos.

> 💡 **Para lembrar:** essas ideias, junto com o interesse econômico, ajudaram a impulsionar as expedições marítimas.$txt$
WHERE md5(content) = '6a8c2c95abb7abc593966bfa73163e1d';

UPDATE unit_contents SET updated_date_at = NOW(), content = $txt$A chegada dos portugueses trouxe **grandes mudanças** para os povos indígenas que já habitavam o território.

Com o tempo, ocorreram:
- **conflitos**;
- **exploração**;
- a **imposição de novos costumes**.

> ⚠️ **Importante:** muitos povos indígenas sofreram com ==doenças trazidas pelos europeus==, além da ==perda de suas terras e de sua autonomia==.$txt$
WHERE md5(content) = '07cd221d274fc5e6fa1512d634db3dc9';

UPDATE unit_contents SET updated_date_at = NOW(), content = $txt$A chegada dos portugueses marcou o início do processo de ==colonização do Brasil==.

Ao longo dos anos, os europeus passaram a:
- **explorar os recursos naturais**;
- **ocupar o território**.

> 💡 **Para lembrar:** isso levou à formação de uma sociedade marcada pela **mistura de culturas**, mas também por **desigualdades e conflitos** que influenciam o país até hoje.$txt$
WHERE md5(content) = '57d070300e2cb84ce7f8d99dc716cbd8';
