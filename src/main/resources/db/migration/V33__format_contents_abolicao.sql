-- =====================================================================
-- V33: evento "Abolição da Escravidão"
--  * texto em blocos, com tópicos e ==destaques== (P02);
--  * "Para lembrar" no campo hint (P42);
--  * marcos ausentes: Lei Eusébio de Queirós (1850), Lei de Terras (1850),
--    Revolta dos Malês (1835), Ceará e Amazonas (1884) (P15);
--  * negros como protagonistas da abolição: Zumbi, Dandara, Luiz Gama,
--    André Rebouças, José do Patrocínio, Dragão do Mar (P24);
--  * "Pressões internas" repetia "Movimentos abolicionistas": agora trata
--    das revoltas e fugas em massa (P22);
--  * dicas e explicações nos exercícios de fixação.
--
-- Cada página só é atualizada se o texto ainda for o original (md5).
-- =====================================================================

-- ---------------------------------------------------------------------
-- Unidade 1: A Luta pela Liberdade
-- ---------------------------------------------------------------------

UPDATE unit_contents SET updated_date_at = NOW(),
    hint = '**Para lembrar:** a escravidão ==sustentou a economia por mais de 300 anos== e foi um sistema profundamente injusto e desumano.',
    content = $txt$A escravidão foi uma das ==bases da economia brasileira== durante mais de três séculos, especialmente na produção de **açúcar**, na **mineração** e no **café**.

Como era esse sistema:
- ==quase 5 milhões de africanos== foram trazidos à força para o Brasil, o maior número de todas as Américas;
- viviam sob **violência**, **exploração** e **ausência de direitos**;
- o sistema garantia **lucros para as elites** e criava profundas desigualdades.

Os africanos e seus descendentes também ajudaram a formar a **cultura** do país, com costumes, crenças, músicas, comidas e conhecimentos que influenciam o Brasil até hoje.

> ⚠️ **Importante:** mesmo sendo importante para a economia da época, a escravidão foi um sistema ==profundamente injusto e desumano==.$txt$
WHERE md5(content) = 'f341313318c50dc32ec0c0bc75f1bb99';

UPDATE unit_contents SET updated_date_at = NOW(),
    hint = '**Para lembrar:** os escravizados ==nunca aceitaram passivamente== a escravidão: fugiam, formavam quilombos e preservavam sua cultura.',
    content = $txt$As pessoas escravizadas ==resistiram de diversas formas==:
- **fugiam** e formavam comunidades chamadas ==quilombos==;
- **preservavam** suas culturas, religiões, línguas e tradições, mesmo sob repressão;
- **desaceleravam** o trabalho ou sabotavam atividades;
- **compravam** a própria liberdade, juntando dinheiro por anos.

O ==Quilombo dos Palmares==, em Alagoas, resistiu por quase um século e chegou a reunir milhares de pessoas. Seus líderes mais conhecidos foram ==Zumbi== e **Dandara**.

> 💡 **Curiosidade:** Zumbi foi morto em **20 de novembro de 1695**. Essa data é hoje o ==Dia da Consciência Negra==.$txt$
WHERE md5(content) = '18946eec5d0c60e35becd250481c4d30';

UPDATE unit_contents SET updated_date_at = NOW(),
    hint = '**Para lembrar:** o abolicionismo teve ==líderes negros==, como Luiz Gama, André Rebouças, José do Patrocínio e o Dragão do Mar.',
    content = $txt$Ao longo do século XIX, surgiram ==movimentos abolicionistas== que defendiam o fim da escravidão.

O que eles faziam:
- organizavam **campanhas** e **debates públicos**;
- escreviam **artigos** em jornais;
- **ajudavam fugas** e arrecadavam dinheiro para comprar alforrias;
- **pressionavam** o governo por mudanças.

Muitos dos principais abolicionistas eram ==homens negros==:
- **Luiz Gama**, que foi escravizado e se tornou advogado, libertou centenas de pessoas na Justiça;
- **André Rebouças**, engenheiro, e **José do Patrocínio**, jornalista;
- **Francisco José do Nascimento**, o ==Dragão do Mar==, jangadeiro que liderou a recusa em transportar escravizados no porto de Fortaleza, em 1881.$txt$
WHERE md5(content) = 'c5c8e3dbeb28628b914f8bd11253f19b';

UPDATE unit_contents SET updated_date_at = NOW(),
    hint = '**Para lembrar:** antes da Lei Áurea vieram leis graduais: ==1850== (fim do tráfico), ==1871== (Ventre Livre) e ==1885== (Sexagenários).',
    content = $txt$Antes da abolição completa, foram criadas leis que reduziam a escravidão ==aos poucos==:
1. **Lei Eusébio de Queirós (1850)**: proibiu o ==tráfico de africanos== para o Brasil;
2. **Lei do Ventre Livre (1871)**: declarava livres os filhos de mulheres escravizadas nascidos a partir dali;
3. **Lei dos Sexagenários (1885)**: libertava pessoas com mais de 60 anos.

Essas leis tinham ==muitas limitações==:
- os filhos "livres" podiam ficar com os senhores até os 21 anos;
- poucos escravizados chegavam aos 60 anos;
- muitos libertos continuavam vivendo em condições precárias.

O fim da escravidão foi um processo **gradual** e cheio de **contradições**.$txt$
WHERE md5(content) = '041298a70a2b7750ce80c49551bbeec0';

-- ---------------------------------------------------------------------
-- Unidade 2: Pressões pela Abolição
-- ---------------------------------------------------------------------

-- Antes repetia "Movimentos abolicionistas". Agora mostra a luta dos próprios escravizados.
UPDATE unit_contents SET updated_date_at = NOW(),
    title = 'Revoltas e fugas em massa',
    hint = '**Para lembrar:** ==revoltas e fugas em massa== dos próprios escravizados enfraqueceram o sistema e aceleraram a abolição.',
    content = $txt$A maior pressão pelo fim da escravidão veio ==dos próprios escravizados==.

Algumas revoltas marcaram o século XIX:
- a ==Revolta dos Malês== (1835), em Salvador, organizada por africanos muçulmanos, foi uma das maiores revoltas urbanas de escravizados das Américas;
- a **Balaiada** (1838-1841), no Maranhão, teve a participação de milhares de escravizados liderados por **Cosme Bento**.

Nos anos **1880**, as ==fugas em massa== se espalharam pelas fazendas de café de São Paulo, muitas com ajuda de grupos abolicionistas como os **Caifazes**.

Junto com a campanha de intelectuais e jornalistas, isso criou um ambiente de **instabilidade** que tornou a escravidão ==impossível de manter==.$txt$
WHERE md5(content) = '115bb339355b1c1bc342ffe2a9dee3a2';

UPDATE unit_contents SET updated_date_at = NOW(),
    hint = '**Para lembrar:** a ==Inglaterra pressionou o Brasil== a acabar com o tráfico, por interesses econômicos e ideais políticos.',
    content = $txt$Outros países, especialmente a ==Inglaterra==, pressionavam o Brasil a acabar com a escravidão.

Por que a Inglaterra se importava?
- já tinha abolido a escravidão em suas colônias;
- defendia o **trabalho assalariado**, que ampliava o mercado consumidor para seus produtos;
- havia também **ideais políticos** e campanhas humanitárias.

> 💡 **Curiosidade:** pela lei **Bill Aberdeen** (1845), a Marinha inglesa passou a ==apreender navios negreiros== no Atlântico, inclusive brasileiros. Essa pressão levou o Brasil a aprovar a Lei Eusébio de Queirós, em 1850.$txt$
WHERE md5(content) = '3b7ed6c6cca72d6e68eb8c0f3df62421';

UPDATE unit_contents SET updated_date_at = NOW(),
    hint = '**Para lembrar:** com o fim do tráfico, os fazendeiros passaram a trazer ==imigrantes europeus== como trabalhadores assalariados.',
    content = $txt$Ao longo do século XIX, a economia brasileira começou a mudar.

O que aconteceu:
- com o fim do tráfico (1850), ficou **mais difícil e caro** conseguir escravizados;
- o ==trabalho assalariado== passou a ser visto como alternativa em alguns setores;
- fazendeiros de café passaram a trazer ==imigrantes europeus==, principalmente italianos.

A escravidão deixou de ser vista como essencial em todos os lugares, o que ajudou a ==enfraquecer o sistema escravista==.$txt$
WHERE md5(content) = '4f687cc0294485d8721ca3ce284c01a3';

UPDATE unit_contents SET updated_date_at = NOW(),
    hint = '**Para lembrar:** a ==Lei Áurea (13 de maio de 1888)== acabou com a escravidão, resultado de décadas de luta e pressões.',
    content = $txt$Em ==13 de maio de 1888==, a **princesa Isabel** assinou a ==Lei Áurea==, que colocou fim oficial à escravidão no Brasil.

Antes disso, algumas províncias já tinham saído na frente:
- o **Ceará** aboliu a escravidão em **março de 1884**;
- o **Amazonas**, em **julho de 1884**.

A lei tinha **apenas dois artigos** e encerrou legalmente um sistema que durou mais de três séculos. O Brasil foi o ==último país das Américas== a abolir a escravidão.

> ⚠️ **Importante:** a Lei Áurea foi resultado das **lutas dos escravizados**, da campanha abolicionista e de pressões econômicas e políticas. Ela acabou com a escravidão, mas ==não resolveu os problemas sociais==.$txt$
WHERE md5(content) = 'ff30b41a0a80b68ae411d84313e27b74';

-- ---------------------------------------------------------------------
-- Unidade 3: Depois da Abolição
-- ---------------------------------------------------------------------

UPDATE unit_contents SET updated_date_at = NOW(),
    hint = '**Para lembrar:** os libertos ==não receberam terra, educação nem trabalho== do governo.',
    content = $txt$Após a abolição, as pessoas libertas ==não receberam apoio do governo==:
- sem acesso à **terra**;
- sem acesso à **educação**;
- sem **oportunidades de trabalho**.

> 💡 **Curiosidade:** desde a **Lei de Terras (1850)**, só era possível conseguir terra ==comprando==. Quem acabava de sair da escravidão, sem dinheiro, ficava sem chance de ter onde plantar.

Muitas pessoas libertas tiveram que sobreviver em condições precárias. Essa ausência de políticas públicas teve ==consequências duradouras== na sociedade brasileira.$txt$
WHERE md5(content) = 'ea699582b4129d7abb8af8e15c90d884';

UPDATE unit_contents SET updated_date_at = NOW(),
    hint = '**Para lembrar:** depois da abolição, o ==racismo== continuou excluindo a população negra. A lei sozinha não mudou a realidade.',
    content = $txt$A abolição ==não resolveu== os problemas sociais.

O que os ex-escravizados enfrentaram:
- **preconceito** e ==racismo==;
- preferência dos patrões por **imigrantes** nos melhores empregos;
- falta de **moradia**: muitos foram viver em cortiços e nos morros das cidades.

Essas desigualdades ==persistem até hoje== e fazem parte dos desafios sociais do Brasil.

> ⚠️ **Importante:** isso mostra que ==mudanças na lei nem sempre bastam== para transformar a realidade.$txt$
WHERE md5(content) = '8f24c517303f65604353cf2fa2c48100';

UPDATE unit_contents SET updated_date_at = NOW(),
    hint = '**Para lembrar:** a passagem para o ==trabalho livre== foi lenta e desigual, e a população negra se organizou para lutar por direitos.',
    content = $txt$O fim da escravidão trouxe mudanças importantes:
- ampliação do ==trabalho livre== e assalariado;
- novas formas de **organização econômica**.

Essas transformações foram ==lentas e desiguais==: enquanto alguns setores se desenvolveram, outros continuaram marcados por dificuldades.

A população negra também se **organizou**: criou jornais, associações e clubes, e mais tarde movimentos como a **Frente Negra Brasileira** (1931), para lutar por direitos e contra o racismo.$txt$
WHERE md5(content) = 'be0cccbdedeb64d858d908b9b25051b4';

UPDATE unit_contents SET updated_date_at = NOW(),
    hint = '**Para lembrar:** a abolição é um ==marco==, mas suas consequências ainda são discutidas e sentidas hoje.',
    content = $txt$A abolição é um ==marco== na história do Brasil: representou o fim de um sistema profundamente injusto.

Mas seus efeitos continuam sendo discutidos até hoje:
- nas **desigualdades** sociais e econômicas;
- no **racismo** que ainda existe;
- na valorização da **cultura afro-brasileira**.

> 💡 **Curiosidade:** desde **2003**, a lei obriga as escolas a ensinar ==história e cultura afro-brasileira==. Em **2023**, o **20 de novembro** virou feriado nacional.

Compreender esse processo é essencial para entender os desafios atuais e construir uma ==sociedade mais justa==.$txt$
WHERE md5(content) = '7a95276aa80f33d62d7d83ade9459e4b';


-- ---------------------------------------------------------------------
-- Exercícios de fixação: dica (pista) e explicação da resposta
-- ---------------------------------------------------------------------

UPDATE questions q SET updated_date_at = NOW(), hint = v.hint, explanation = v.explanation
FROM (VALUES
    ('Qual foi uma forma de resistência à escravidão?',
     'Lembre-se de Palmares, liderado por Zumbi.',
     'Os escravizados fugiam e formavam quilombos, como Palmares, uma das maiores formas de resistência.'),
    ('Qual era a base da economia brasileira durante o período escravista?',
     'Quem fazia o trabalho nos engenhos, nas minas e nos cafezais?',
     'Por mais de três séculos, a economia brasileira dependeu do trabalho forçado de africanos escravizados e seus descendentes.'),
    ('Como as pessoas escravizadas reagiam ao sistema?',
     'Pense nas fugas, nos quilombos e na preservação da cultura.',
     'Os escravizados resistiam de várias formas: fugas, quilombos, revoltas, sabotagem e a preservação de sua cultura.'),
    ('Qual país pressionava o Brasil pelo fim da escravidão?',
     'Lembre-se da lei Bill Aberdeen e dos navios que apreendiam negreiros.',
     'A Inglaterra pressionava o Brasil por interesses econômicos e ideais políticos, chegando a apreender navios negreiros.'),
    ('Quem também pressionava internamente pela abolição?',
     'Pense em Luiz Gama, José do Patrocínio e André Rebouças.',
     'Os movimentos abolicionistas, com muitos líderes negros, faziam campanhas, ajudavam fugas e pressionavam o governo.'),
    ('A lei que aboliu definitivamente a escravidão no Brasil em 1888 ficou conhecida como Lei ___________.',
     'O nome da lei lembra o ouro.',
     'A Lei Áurea, assinada pela princesa Isabel em 13 de maio de 1888, acabou oficialmente com a escravidão.'),
    ('Qual foi um impacto da abolição na sociedade?',
     'A lei mudou de um dia para o outro. E a sociedade, mudou tão rápido?',
     'A passagem para o trabalho livre foi lenta e desigual, e muitas dificuldades continuaram.'),
    ('O que aconteceu com os ex-escravizados após a abolição?',
     'Lembre-se da Lei de Terras e da falta de políticas públicas.',
     'Os libertos não receberam terra, educação nem trabalho do Estado e tiveram que sobreviver por conta própria.'),
    ('A abolição resolveu as desigualdades sociais?',
     'Pense no racismo e na exclusão que vieram depois de 1888.',
     'Não: sem apoio e enfrentando racismo, a população negra continuou excluída, e essas desigualdades persistem até hoje.')
) AS v(statement, hint, explanation)
WHERE q.statement = v.statement
  AND q.hint IS NULL
  AND q.activity_id IN (
      SELECT a.id FROM activities a
      JOIN units u ON u.id = a.unit_id
      JOIN history_events e ON e.id = u.history_event_id
      WHERE e.name = 'Abolição da Escravidão'
  );
