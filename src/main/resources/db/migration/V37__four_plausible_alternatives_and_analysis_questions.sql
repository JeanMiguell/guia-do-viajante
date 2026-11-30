-- =====================================================================
-- V37: qualidade dos exercícios (prioridade 10 do plano)
--  P23: toda questão de múltipla escolha passa a ter 4 alternativas
--       plausíveis. As alternativas erradas existentes são reescritas no
--       próprio registro (respostas de alunos apontam para elas) e entra
--       uma 4ª. Saem distratores absurdos ("invenção da internet",
--       "fim das cidades", "clima frio"...).
--  P12: uma questão de análise por evento, na última unidade, com dica e
--       explicação (causa e consequência, comparação de pontos de vista).
--
-- Só altera a linha do tempo padrão do sistema, e só questões que ainda
-- têm 3 alternativas (rodar de novo não muda nada).
-- =====================================================================

CREATE TEMP TABLE v37_alt (statement TEXT, ord INT, texto TEXT);

INSERT INTO v37_alt (statement, ord, texto) VALUES
-- Chegada dos Portugueses: exercícios
('Além da economia, qual outro objetivo motivava as navegações?', 1, 'Fugir das epidemias que atingiam a Europa'),
('Além da economia, qual outro objetivo motivava as navegações?', 2, 'Encontrar terras para o plantio de trigo'),
('Além da economia, qual outro objetivo motivava as navegações?', 3, 'Pesquisar a vida marinha dos oceanos'),
('Por que a chegada dos portugueses, em 1500, é considerada o começo do contato que levaria à colonização?', 1, 'Porque Cabral fundou ali a primeira capital do Brasil'),
('Por que a chegada dos portugueses, em 1500, é considerada o começo do contato que levaria à colonização?', 2, 'Porque o território foi dividido em capitanias naquele mesmo ano'),
('Por que a chegada dos portugueses, em 1500, é considerada o começo do contato que levaria à colonização?', 3, 'Porque os indígenas aceitaram de imediato o domínio português'),
('Por que os europeus buscavam novas rotas marítimas no século XV?', 1, 'Para encontrar ouro na costa da Europa'),
('Por que os europeus buscavam novas rotas marítimas no século XV?', 2, 'Para fugir das guerras religiosas no continente'),
('Por que os europeus buscavam novas rotas marítimas no século XV?', 3, 'Para levar colonos às terras já conhecidas da América'),
('Por que os portugueses usaram a "volta do mar"?', 1, 'Para fugir de piratas que atacavam perto da costa'),
('Por que os portugueses usaram a "volta do mar"?', 2, 'Para encurtar a distância até as Índias'),
('Por que os portugueses usaram a "volta do mar"?', 3, 'Para chegar antes dos espanhóis às novas terras'),
('Qual era o objetivo oficial da viagem de Cabral?', 1, 'Descobrir novas terras no Atlântico Sul'),
('Qual era o objetivo oficial da viagem de Cabral?', 2, 'Levar colonos para fundar vilas no Brasil'),
('Qual era o objetivo oficial da viagem de Cabral?', 3, 'Conquistar territórios da Espanha na América'),
('Qual era o principal tipo de navio da frota de Cabral, usado para carga na rota das Índias?', 1, 'Caravelas'),
('Qual era o principal tipo de navio da frota de Cabral, usado para carga na rota das Índias?', 2, 'Galeões'),
('Qual era o principal tipo de navio da frota de Cabral, usado para carga na rota das Índias?', 3, 'Bergantins'),
('Qual foi uma consequência importante da Expansão Marítima?', 1, 'Fim do comércio de especiarias na Europa'),
('Qual foi uma consequência importante da Expansão Marítima?', 2, 'Perda de poder de Portugal e da Espanha'),
('Qual foi uma consequência importante da Expansão Marítima?', 3, 'Isolamento dos reinos europeus do resto do mundo'),
('Qual foi um impacto para os povos indígenas?', 1, 'Maior autonomia sobre seus territórios'),
('Qual foi um impacto para os povos indígenas?', 2, 'Aumento da população indígena no litoral'),
('Qual foi um impacto para os povos indígenas?', 3, 'Proteção das aldeias pela Coroa portuguesa'),
-- Chegada dos Portugueses: avaliação
('Como a chegada dos portugueses impactou as populações indígenas?', 1, 'Fortaleceu as alianças entre todos os povos indígenas'),
('Como a chegada dos portugueses impactou as populações indígenas?', 2, 'Trouxe apenas trocas comerciais vantajosas'),
('Como a chegada dos portugueses impactou as populações indígenas?', 3, 'Não mudou a vida das aldeias do litoral'),
('Como a expansão marítima contribuiu para mudanças globais?', 1, 'Restringiu o comércio ao mar Mediterrâneo'),
('Como a expansão marítima contribuiu para mudanças globais?', 2, 'Isolou a Europa das outras regiões'),
('Como a expansão marítima contribuiu para mudanças globais?', 3, 'Diminuiu as trocas entre a Europa e a Ásia'),
('Como foi o primeiro contato com os povos indígenas?', 1, 'Com uma guerra logo no desembarque'),
('Como foi o primeiro contato com os povos indígenas?', 2, 'Sem nenhuma comunicação entre os grupos'),
('Como foi o primeiro contato com os povos indígenas?', 3, 'Com a assinatura de um tratado de paz'),
('O que facilitou o sucesso das navegações portuguesas?', 1, 'O apoio dos comerciantes árabes e italianos'),
('O que facilitou o sucesso das navegações portuguesas?', 2, 'A proximidade de Portugal com as Índias'),
('O que facilitou o sucesso das navegações portuguesas?', 3, 'A falta de interesse de outros reinos pelo mar'),
('Por que os europeus queriam evitar intermediários no comércio?', 1, 'Para proteger os comerciantes italianos'),
('Por que os europeus queriam evitar intermediários no comércio?', 2, 'Porque as especiarias eram proibidas na Europa'),
('Por que os europeus queriam evitar intermediários no comércio?', 3, 'Para vender menos especiarias e manter os preços'),
('Por que os portugueses utilizavam a "volta do mar"?', 1, 'Para navegar sempre perto da costa africana'),
('Por que os portugueses utilizavam a "volta do mar"?', 2, 'Para encurtar a viagem em linha reta'),
('Por que os portugueses utilizavam a "volta do mar"?', 3, 'Para fugir das tempestades do Mediterrâneo'),
('Qual era o principal objetivo das Grandes Navegações?', 1, 'Levar camponeses europeus para novas terras'),
('Qual era o principal objetivo das Grandes Navegações?', 2, 'Explorar o interior do continente africano'),
('Qual era o principal objetivo das Grandes Navegações?', 3, 'Fundar colônias de povoamento na Ásia'),
('Qual relação existe entre tecnologia naval e expansão territorial?', 1, 'Os navios eram usados só para a pesca no litoral'),
('Qual relação existe entre tecnologia naval e expansão territorial?', 2, 'Não havia relação: as viagens dependiam só da sorte'),
('Qual relação existe entre tecnologia naval e expansão territorial?', 3, 'A tecnologia diminuiu o interesse por novas rotas'),
-- Capitanias Hereditárias: exercícios
('Como a divisão em capitanias ajudava na administração do território?', 1, 'Concentrando todas as decisões no rei, em Lisboa'),
('Como a divisão em capitanias ajudava na administração do território?', 2, 'Entregando o governo aos povos indígenas de cada região'),
('Como a divisão em capitanias ajudava na administração do território?', 3, 'Criando uma única cidade para administrar toda a colônia'),
('O que levou à criação do Governo-Geral?', 1, 'O sucesso das capitanias, que queriam se unir'),
('O que levou à criação do Governo-Geral?', 2, 'A chegada da família real ao Brasil'),
('O que levou à criação do Governo-Geral?', 3, 'A invasão holandesa em Pernambuco'),
('Por que a maioria das capitanias hereditárias fracassou?', 1, 'Excesso de dinheiro enviado pela Coroa'),
('Por que a maioria das capitanias hereditárias fracassou?', 2, 'Território pequeno demais para a agricultura'),
('Por que a maioria das capitanias hereditárias fracassou?', 3, 'Proibição do cultivo de cana-de-açúcar'),
('Por que o sucesso das capitanias dependia dos donatários?', 1, 'Porque os donatários eram donos absolutos das terras'),
('Por que o sucesso das capitanias dependia dos donatários?', 2, 'Porque o rei governava cada capitania de Lisboa'),
('Por que o sucesso das capitanias dependia dos donatários?', 3, 'Porque os colonos escolhiam os donatários por votação'),
('Por que Portugal decidiu dividir o território brasileiro em capitanias?', 1, 'Porque queria devolver parte das terras à Espanha'),
('Por que Portugal decidiu dividir o território brasileiro em capitanias?', 2, 'Porque os povos indígenas exigiram a divisão'),
('Por que Portugal decidiu dividir o território brasileiro em capitanias?', 3, 'Porque o território já estava todo ocupado por colonos'),
('Qual era a relação entre os donatários e a Coroa portuguesa?', 1, 'Eles eram donos absolutos da terra e podiam vendê-la'),
('Qual era a relação entre os donatários e a Coroa portuguesa?', 2, 'Eles eram funcionários do rei da Espanha'),
('Qual era a relação entre os donatários e a Coroa portuguesa?', 3, 'Eles governavam sem nenhuma obrigação com o rei'),
('Qual era o principal objetivo da criação das capitanias hereditárias?', 1, 'Encerrar o comércio com a Europa'),
('Qual era o principal objetivo da criação das capitanias hereditárias?', 2, 'Criar um país independente de Portugal'),
('Qual era o principal objetivo da criação das capitanias hereditárias?', 3, 'Proteger as terras indígenas da ocupação'),
('Qual foi uma consequência importante do sistema de capitanias?', 1, 'Fim da colonização portuguesa'),
('Qual foi uma consequência importante do sistema de capitanias?', 2, 'Divisão igual de terras entre todos os colonos'),
('Qual foi uma consequência importante do sistema de capitanias?', 3, 'Independência das capitanias em relação a Portugal'),
('Quem eram os donatários e qual era sua função?', 1, 'Líderes indígenas escolhidos para governar'),
('Quem eram os donatários e qual era sua função?', 2, 'Reis que governavam Portugal'),
('Quem eram os donatários e qual era sua função?', 3, 'Comerciantes holandeses que financiavam os engenhos'),
-- Capitanias Hereditárias: avaliação
('Por que muitas capitanias fracassaram?', 1, 'Excesso de dinheiro enviado pela Coroa'),
('Por que muitas capitanias fracassaram?', 2, 'Falta de terras para dividir entre os colonos'),
('Por que muitas capitanias fracassaram?', 3, 'Proibição de fundar vilas'),
('Por que Portugal criou o sistema de capitanias hereditárias?', 1, 'Para devolver as terras aos povos indígenas'),
('Por que Portugal criou o sistema de capitanias hereditárias?', 2, 'Para dividir o Brasil com a Espanha'),
('Por que Portugal criou o sistema de capitanias hereditárias?', 3, 'Para transformar o Brasil em um reino independente'),
('Por que Portugal transferiu responsabilidades para os donatários?', 1, 'Porque havia perdido o território para a França'),
('Por que Portugal transferiu responsabilidades para os donatários?', 2, 'Porque os donatários compraram as terras do rei'),
('Por que Portugal transferiu responsabilidades para os donatários?', 3, 'Porque o rei pretendia morar no Brasil'),
('Quais eram deveres dos donatários?', 1, 'Apenas cobrar impostos e enviá-los ao rei'),
('Quais eram deveres dos donatários?', 2, 'Explorar ouro e prata nas minas'),
('Quais eram deveres dos donatários?', 3, 'Governar também as capitanias vizinhas'),
('Qual consequência levou à criação do Governo-Geral?', 1, 'Sucesso total das capitanias'),
('Qual consequência levou à criação do Governo-Geral?', 2, 'Chegada da família real ao Brasil'),
('Qual consequência levou à criação do Governo-Geral?', 3, 'Fim do comércio de pau-brasil'),
('Qual era o papel das sesmarias?', 1, 'Cobrar impostos dos colonos'),
('Qual era o papel das sesmarias?', 2, 'Construir navios para a Coroa'),
('Qual era o papel das sesmarias?', 3, 'Demarcar as terras dos povos indígenas'),
('Qual era uma das principais atividades econômicas incentivadas?', 1, 'Mineração de ouro'),
('Qual era uma das principais atividades econômicas incentivadas?', 2, 'Criação de gado para exportação'),
('Qual era uma das principais atividades econômicas incentivadas?', 3, 'Extração de borracha'),
('Qual relação existe entre capitanias e economia colonial?', 1, 'Criaram as primeiras indústrias do Brasil'),
('Qual relação existe entre capitanias e economia colonial?', 2, 'Voltaram a produção para o consumo dos indígenas'),
('Qual relação existe entre capitanias e economia colonial?', 3, 'Acabaram com o comércio com a Europa'),
-- Invasões Holandesas
('Por que a economia do Nordeste foi afetada após a saída dos holandeses?', 1, 'Porque o açúcar deixou de ser consumido na Europa'),
('Por que a economia do Nordeste foi afetada após a saída dos holandeses?', 2, 'Porque os holandeses destruíram todos os engenhos'),
('Por que a economia do Nordeste foi afetada após a saída dos holandeses?', 3, 'Porque Portugal proibiu a exportação de açúcar'),
('Por que o Nordeste brasileiro era alvo de interesse dos holandeses?', 1, 'Por causa das minas de ouro'),
('Por que o Nordeste brasileiro era alvo de interesse dos holandeses?', 2, 'Por causa das plantações de café'),
('Por que o Nordeste brasileiro era alvo de interesse dos holandeses?', 3, 'Por causa da extração de borracha'),
('Qual atividade econômica foi mantida pelos holandeses?', 1, 'Extração de pau-brasil como atividade principal'),
('Qual atividade econômica foi mantida pelos holandeses?', 2, 'Mineração de ouro'),
('Qual atividade econômica foi mantida pelos holandeses?', 3, 'Cultivo de café'),
('Qual foi a primeira região invadida pelos holandeses no Brasil?', 1, 'Pernambuco'),
('Qual foi a primeira região invadida pelos holandeses no Brasil?', 2, 'Rio de Janeiro'),
('Qual foi a primeira região invadida pelos holandeses no Brasil?', 3, 'Maranhão'),
('Quem governou o Brasil holandês durante seu período mais organizado?', 1, 'Tomé de Sousa'),
('Quem governou o Brasil holandês durante seu período mais organizado?', 2, 'Duarte Coelho'),
('Quem governou o Brasil holandês durante seu período mais organizado?', 3, 'Henrique Dias'),
-- Chegada da Família Real
('O que a abertura dos portos permitiu?', 1, 'O fim das exportações de açúcar'),
('O que a abertura dos portos permitiu?', 2, 'O comércio apenas com Portugal'),
('O que a abertura dos portos permitiu?', 3, 'A proibição de produtos ingleses'),
('O que aconteceu com Portugal nesse período?', 1, 'Entrou em guerra contra a Inglaterra'),
('O que aconteceu com Portugal nesse período?', 2, 'Tornou-se uma república'),
('O que aconteceu com Portugal nesse período?', 3, 'Foi atacado pela Holanda'),
('Por que a família real portuguesa veio para o Brasil?', 1, 'Para declarar a independência do Brasil'),
('Por que a família real portuguesa veio para o Brasil?', 2, 'Para fugir de uma epidemia em Lisboa'),
('Por que a família real portuguesa veio para o Brasil?', 3, 'Para explorar as minas de ouro'),
('Qual cidade se tornou o centro político do Império?', 1, 'Salvador'),
('Qual cidade se tornou o centro político do Império?', 2, 'Lisboa'),
('Qual cidade se tornou o centro político do Império?', 3, 'Olinda'),
('Qual evento europeu levou à vinda da Corte ao Brasil?', 1, 'Independência dos Estados Unidos'),
('Qual evento europeu levou à vinda da Corte ao Brasil?', 2, 'Revolução Industrial'),
('Qual evento europeu levou à vinda da Corte ao Brasil?', 3, 'Revolução Liberal do Porto'),
('Qual foi a sequência correta dos acontecimentos?', 1, 'Fuga da Corte -> Invasão de Portugal -> Chegada ao Brasil'),
('Qual foi a sequência correta dos acontecimentos?', 2, 'Chegada ao Brasil -> Invasão de Portugal -> Fuga da Corte'),
('Qual foi a sequência correta dos acontecimentos?', 3, 'Invasão de Portugal -> Chegada ao Brasil -> Fuga da Corte'),
('Qual foi uma consequência da chegada da Corte ao Brasil?', 1, 'Fim da escravidão no Brasil'),
('Qual foi uma consequência da chegada da Corte ao Brasil?', 2, 'Mudança da capital para Salvador'),
('Qual foi uma consequência da chegada da Corte ao Brasil?', 3, 'Proibição do comércio com a Inglaterra'),
('Qual foi uma mudança importante após a chegada da Corte?', 1, 'Abolição da escravidão'),
('Qual foi uma mudança importante após a chegada da Corte?', 2, 'Proclamação da República'),
('Qual foi uma mudança importante após a chegada da Corte?', 3, 'Criação das capitanias hereditárias'),
('Qual impacto ocorreu com a chegada da Corte?', 1, 'Redução da população do Rio de Janeiro'),
('Qual impacto ocorreu com a chegada da Corte?', 2, 'Fechamento das escolas e bibliotecas'),
('Qual impacto ocorreu com a chegada da Corte?', 3, 'Fim do comércio com a Europa'),
-- Independência do Brasil
('O que aconteceu com as desigualdades sociais após a independência?', 1, 'Acabaram com a Constituição de 1824'),
('O que aconteceu com as desigualdades sociais após a independência?', 2, 'Foram eliminadas logo após o Grito do Ipiranga'),
('O que aconteceu com as desigualdades sociais após a independência?', 3, 'Diminuíram porque a escravidão acabou em 1822'),
('O que foi o Dia do Fico?', 1, 'A volta de Dom João VI a Portugal'),
('O que foi o Dia do Fico?', 2, 'A declaração da independência às margens do Ipiranga'),
('O que foi o Dia do Fico?', 3, 'A coroação de Dom Pedro como imperador'),
('Por que o Brasil começou a desejar maior autonomia em relação a Portugal?', 1, 'Porque Portugal deu total liberdade comercial ao Brasil'),
('Por que o Brasil começou a desejar maior autonomia em relação a Portugal?', 2, 'Porque o Brasil já era independente desde 1808'),
('Por que o Brasil começou a desejar maior autonomia em relação a Portugal?', 3, 'Porque a Inglaterra ordenou a separação'),
('Qual característica marcou o Brasil independente?', 1, 'Igualdade social imediata'),
('Qual característica marcou o Brasil independente?', 2, 'Voto para toda a população'),
('Qual característica marcou o Brasil independente?', 3, 'Fim da monarquia'),
('Qual fator internacional influenciou a independência do Brasil?', 1, 'A abolição da escravidão nos Estados Unidos'),
('Qual fator internacional influenciou a independência do Brasil?', 2, 'A unificação da Alemanha'),
('Qual fator internacional influenciou a independência do Brasil?', 3, 'A crise do açúcar no Caribe'),
('Qual foi o marco da independência do Brasil?', 1, 'Dia do Fico'),
('Qual foi o marco da independência do Brasil?', 2, 'Chegada da família real'),
('Qual foi o marco da independência do Brasil?', 3, 'Abertura dos portos'),
('Qual foi o sistema de governo adotado após a independência?', 1, 'República presidencialista'),
('Qual foi o sistema de governo adotado após a independência?', 2, 'República parlamentarista'),
('Qual foi o sistema de governo adotado após a independência?', 3, 'Governo-Geral colonial'),
-- Abolição da Escravidão
('A abolição resolveu as desigualdades sociais?', 1, 'Sim, porque os libertos receberam terras'),
('A abolição resolveu as desigualdades sociais?', 2, 'Sim, graças às indenizações aos ex-escravizados'),
('A abolição resolveu as desigualdades sociais?', 3, 'Sim, a Lei Áurea garantiu escola para todos'),
('Como as pessoas escravizadas reagiam ao sistema?', 1, 'Aceitavam o sistema sem reagir'),
('Como as pessoas escravizadas reagiam ao sistema?', 2, 'Só reagiam quando a Inglaterra pressionava'),
('Como as pessoas escravizadas reagiam ao sistema?', 3, 'Esperavam a decisão do governo, sem se organizar'),
('O que aconteceu com os ex-escravizados após a abolição?', 1, 'Receberam terras pela Lei de Terras'),
('O que aconteceu com os ex-escravizados após a abolição?', 2, 'Ganharam indenização do governo'),
('O que aconteceu com os ex-escravizados após a abolição?', 3, 'Foram contratados pelo Estado'),
('Qual era a base da economia brasileira durante o período escravista?', 1, 'Trabalho assalariado de imigrantes'),
('Qual era a base da economia brasileira durante o período escravista?', 2, 'Trabalho industrial nas fábricas'),
('Qual era a base da economia brasileira durante o período escravista?', 3, 'Pequenas propriedades familiares'),
('Qual foi uma forma de resistência à escravidão?', 1, 'Votação de leis no Parlamento'),
('Qual foi uma forma de resistência à escravidão?', 2, 'Alistamento voluntário nas fazendas'),
('Qual foi uma forma de resistência à escravidão?', 3, 'Apoio aos senhores de engenho'),
('Qual foi um impacto da abolição na sociedade?', 1, 'Igualdade imediata entre todos'),
('Qual foi um impacto da abolição na sociedade?', 2, 'Fim imediato do preconceito'),
('Qual foi um impacto da abolição na sociedade?', 3, 'Distribuição de terras aos libertos'),
('Qual país pressionava o Brasil pelo fim da escravidão?', 1, 'Espanha'),
('Qual país pressionava o Brasil pelo fim da escravidão?', 2, 'França'),
('Qual país pressionava o Brasil pelo fim da escravidão?', 3, 'Portugal'),
('Quem também pressionava internamente pela abolição?', 1, 'Os grandes fazendeiros de café'),
('Quem também pressionava internamente pela abolição?', 2, 'Os senhores de engenho do Nordeste'),
('Quem também pressionava internamente pela abolição?', 3, 'Somente a Igreja Católica'),
-- Proclamação da República
('A participação política aumentou imediatamente após a República?', 1, 'Sim, todos passaram a votar'),
('A participação política aumentou imediatamente após a República?', 2, 'Sim, mulheres e analfabetos ganharam o voto'),
('A participação política aumentou imediatamente após a República?', 3, 'Sim, o voto passou a ser secreto'),
('O que motivou o movimento republicano?', 1, 'Apoio total ao imperador'),
('O que motivou o movimento republicano?', 2, 'Desejo de voltar a ser colônia de Portugal'),
('O que motivou o movimento republicano?', 3, 'Pedido da Inglaterra'),
('Qual evento contribuiu para o desgaste da monarquia?', 1, 'A derrota do Brasil na Guerra do Paraguai'),
('Qual evento contribuiu para o desgaste da monarquia?', 2, 'A Independência dos Estados Unidos'),
('Qual evento contribuiu para o desgaste da monarquia?', 3, 'A chegada da família real'),
('Qual foi um fator que contribuiu para a queda da monarquia no Brasil?', 1, 'Apoio unânime da Igreja ao imperador'),
('Qual foi um fator que contribuiu para a queda da monarquia no Brasil?', 2, 'Pedido de Portugal para retomar a colônia'),
('Qual foi um fator que contribuiu para a queda da monarquia no Brasil?', 3, 'Vitória dos republicanos em uma eleição'),
('Qual grupo social estava insatisfeito com a monarquia?', 1, 'Os comerciantes ingleses'),
('Qual grupo social estava insatisfeito com a monarquia?', 2, 'Os imigrantes italianos'),
('Qual grupo social estava insatisfeito com a monarquia?', 3, 'Os padres jesuítas'),
('Qual grupo teve papel importante no movimento republicano?', 1, 'Os escravizados'),
('Qual grupo teve papel importante no movimento republicano?', 2, 'Os bispos da Igreja'),
('Qual grupo teve papel importante no movimento republicano?', 3, 'Os imigrantes italianos');

-- Questões da linha do tempo padrão que ainda têm 3 alternativas
CREATE TEMP TABLE v37_q AS
SELECT q.id, q.statement
FROM questions q
JOIN activities a ON a.id = q.activity_id
LEFT JOIN units u ON u.id = a.unit_id
JOIN history_events e ON e.id = COALESCE(u.history_event_id, a.history_event_id)
JOIN timelines t ON t.id = e.timeline_id AND t.is_default = TRUE
WHERE q.type = 'MULTIPLE_CHOICE'
  AND q.statement IN (SELECT statement FROM v37_alt)
  AND (SELECT count(*) FROM answers x WHERE x.question_id = q.id) = 3;

-- Reescreve as 2 alternativas erradas existentes (mantém o registro)
UPDATE answers an
SET text = v.texto, updated_date_at = NOW()
FROM (
    SELECT a2.id, w.statement,
           row_number() OVER (PARTITION BY a2.question_id ORDER BY a2.created_date_at, a2.id) AS rn
    FROM answers a2
    JOIN v37_q w ON w.id = a2.question_id
    WHERE a2.is_correct = FALSE
) r
JOIN v37_alt v ON v.statement = r.statement AND v.ord = r.rn
WHERE an.id = r.id;

-- Acrescenta a 4ª alternativa
INSERT INTO answers (id, created_date_at, updated_date_at, question_id, text, is_correct)
SELECT gen_random_uuid(), NOW(), NOW(), w.id, v.texto, FALSE
FROM v37_q w
JOIN v37_alt v ON v.statement = w.statement AND v.ord = 3;

DROP TABLE v37_q;
DROP TABLE v37_alt;


-- ---------------------------------------------------------------------
-- P12: uma questão de análise por evento (última unidade)
-- ---------------------------------------------------------------------

CREATE TEMP TABLE v37_analise (atividade TEXT, statement TEXT, hint TEXT, explanation TEXT, certa TEXT, e1 TEXT, e2 TEXT, e3 TEXT);

INSERT INTO v37_analise VALUES
('Exercícios de Fixação - Impactos da Chegada',
 'Por que dizer que o Brasil foi "descoberto" em 1500 é uma visão apenas do ponto de vista europeu?',
 'Pense em quem já vivia neste território quando Cabral chegou.',
 'Para os europeus, a terra era nova. Mas milhões de indígenas já viviam aqui havia milhares de anos, com seus próprios povos, línguas e culturas.',
 'Porque os povos indígenas já viviam aqui havia milhares de anos',
 'Porque os espanhóis tinham fundado vilas aqui antes de Cabral',
 'Porque o território só foi mapeado no século XIX',
 'Porque a carta de Caminha nunca chegou ao rei'),
('Exercícios de Fixação - Resultados do Sistema',
 'Pernambuco prosperou, mas a maioria das capitanias fracassou. O que essa diferença mostra sobre o sistema?',
 'Compare o que Pernambuco tinha e o que faltava às outras capitanias.',
 'O sistema dependia dos recursos e da organização de cada donatário. Onde havia investimento e engenhos, como em Pernambuco, deu certo; onde faltavam, a capitania foi abandonada.',
 'O resultado dependia dos recursos e da organização de cada donatário',
 'Todas as capitanias recebiam o mesmo apoio da Coroa',
 'Só em Pernambuco era permitido plantar cana-de-açúcar',
 'O clima das outras capitanias impedia qualquer plantação'),
('Exercícios de Fixação - Consequências',
 'Por que a vitória sobre os holandeses ajudou a criar um sentimento de pertencimento à terra na colônia?',
 'Lembre-se de quem lutou nas Batalhas dos Guararapes.',
 'Colonos, indígenas liderados por Felipe Camarão e negros liderados por Henrique Dias lutaram juntos. A vitória foi vista como conquista de quem vivia na terra.',
 'Porque colonos, indígenas e negros lutaram juntos pela região',
 'Porque Portugal enviou todo o seu exército para lutar',
 'Porque os holandeses desistiram do Nordeste sem lutar',
 'Porque a Espanha comandou e venceu a guerra sozinha'),
('Exercícios de Fixação - Transformações',
 'Por que a vinda da Corte, sem que fosse esse o objetivo, ajudou a preparar a independência?',
 'Pense no que o Brasil ganhou entre 1808 e 1821 e se as elites aceitariam perder isso.',
 'Com a Corte, o Brasil ganhou instituições, comércio livre e o status de Reino Unido. Quando Portugal tentou recolonizá-lo, as elites não aceitaram perder essa autonomia.',
 'Porque o Brasil ganhou instituições e autonomia que as elites não queriam perder',
 'Porque Dom João VI defendia a separação de Portugal',
 'Porque a Corte proibiu o comércio entre Brasil e Portugal',
 'Porque Napoleão apoiou a independência do Brasil'),
('Exercícios de Fixação - Brasil Independente',
 'Por que se diz que a independência mudou o governo, mas não mudou a sociedade?',
 'Compare o que mudou na política com o que continuou para a maioria da população.',
 'O Brasil deixou de obedecer a Portugal, mas a escravidão, a concentração de terras e as desigualdades continuaram por décadas.',
 'Porque a escravidão e a concentração de terras continuaram',
 'Porque o Brasil continuou sendo colônia de Portugal',
 'Porque Dom Pedro I devolveu o poder a Dom João VI',
 'Porque a Constituição de 1824 acabou com a monarquia'),
('Exercícios de Fixação - Depois da Abolição',
 'Qual relação existe entre a Lei de Terras (1850) e a situação dos libertos depois de 1888?',
 'Pela Lei de Terras, de que jeito alguém podia conseguir um pedaço de terra?',
 'Desde 1850, a terra só podia ser obtida pela compra. Os libertos, sem dinheiro e sem apoio do governo, ficaram sem terra para plantar e viver.',
 'Como a terra só podia ser comprada, os libertos sem dinheiro ficaram sem ter onde plantar',
 'A Lei de Terras deu um lote de terra a cada liberto',
 'A Lei de Terras proibiu os imigrantes de comprar terras',
 'A Lei de Terras acabou com os grandes latifúndios'),
('Exercícios de Fixação - Novo Regime',
 'A República trocou o imperador por um presidente eleito. Por que isso não significou mais participação do povo?',
 'Lembre-se de quem podia votar e de como era o voto na República Velha.',
 'Mulheres e analfabetos, a maioria da população, não votavam, e o voto aberto permitia pressões e fraudes. Poucos decidiam quem governava.',
 'Porque mulheres e analfabetos não votavam e o voto era aberto',
 'Porque o presidente era escolhido pelo imperador',
 'Porque não havia nenhuma eleição na República Velha',
 'Porque só os militares podiam votar');

INSERT INTO questions (id, created_date_at, updated_date_at, activity_id, statement, type, hint, explanation)
SELECT gen_random_uuid(), NOW(), NOW(), a.id, v.statement, 'MULTIPLE_CHOICE', v.hint, v.explanation
FROM v37_analise v
JOIN activities a ON a.title = v.atividade
JOIN units u ON u.id = a.unit_id
JOIN history_events e ON e.id = u.history_event_id
JOIN timelines t ON t.id = e.timeline_id AND t.is_default = TRUE
WHERE NOT EXISTS (
    SELECT 1 FROM questions q WHERE q.activity_id = a.id AND q.statement = v.statement
);

INSERT INTO answers (id, created_date_at, updated_date_at, question_id, text, is_correct)
SELECT gen_random_uuid(), NOW() + (alt.ord * INTERVAL '1 second'), NOW(), q.id, alt.texto, alt.ord = 0
FROM v37_analise v
JOIN questions q ON q.statement = v.statement
CROSS JOIN LATERAL (VALUES (0, v.certa), (1, v.e1), (2, v.e2), (3, v.e3)) AS alt(ord, texto)
WHERE NOT EXISTS (SELECT 1 FROM answers x WHERE x.question_id = q.id);

DROP TABLE v37_analise;
