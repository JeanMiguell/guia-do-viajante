-- =====================================================================
-- V38: vínculo explícito de cada evento com a BNCC (P25).
-- Uma habilidade por linha: "CÓDIGO — resumo da habilidade".
-- Códigos de História do Ensino Fundamental (anos finais, 7º ao 9º ano).
-- Só preenche eventos da linha do tempo padrão que ainda não têm o campo.
-- =====================================================================

ALTER TABLE history_events ADD COLUMN IF NOT EXISTS bncc_skills TEXT;

UPDATE history_events e SET updated_date_at = NOW(), bncc_skills = v.skills
FROM (VALUES
('Chegada dos Portugueses',
'EF07HI02 — Identificar conexões e interações entre as sociedades da América, da Europa, da África e da Ásia no contexto das navegações.
EF07HI03 — Identificar aspectos das sociedades americanas antes da chegada dos europeus, como formas de organização social, saberes e técnicas.
EF07HI06 — Comparar as navegações no Atlântico e no Pacífico entre os séculos XIV e XVI.
EF07HI09 — Analisar os impactos da conquista europeia da América para as populações ameríndias e identificar as formas de resistência.'),
('Capitanias Hereditárias',
'EF07HI09 — Analisar os impactos da conquista europeia para as populações ameríndias e identificar as formas de resistência.
EF07HI11 — Analisar a formação histórico-geográfica do território da América portuguesa por meio de mapas históricos.
EF07HI13 — Caracterizar a ação dos europeus e suas lógicas mercantis visando ao domínio no mundo atlântico.'),
('Invasões Holandesas',
'EF07HI10 — Analisar, com base em documentos históricos, diferentes interpretações sobre as dinâmicas das sociedades americanas no período colonial.
EF07HI13 — Caracterizar a ação dos europeus e suas lógicas mercantis visando ao domínio no mundo atlântico.
EF07HI16 — Analisar os mecanismos e as dinâmicas do comércio de escravizados, identificando os agentes do tráfico e as regiões africanas de procedência.'),
('Chegada da Família Real',
'EF08HI06 — Aplicar os conceitos de Estado, nação, território, governo e país para o entendimento de conflitos e tensões.
EF08HI12 — Caracterizar a organização política e social no Brasil desde a chegada da Corte portuguesa, em 1808, até 1822.'),
('Independência do Brasil',
'EF08HI05 — Explicar os movimentos e as rebeliões da América portuguesa, articulando temas locais com processos da Europa e das Américas.
EF08HI07 — Identificar e contextualizar as especificidades dos processos de independência nas Américas.
EF08HI12 — Caracterizar a organização política e social no Brasil de 1808 a 1822 e seus desdobramentos.
EF08HI15 — Identificar e analisar o equilíbrio das forças e os sujeitos envolvidos nas disputas políticas do Primeiro e do Segundo Reinado.'),
('Abolição da Escravidão',
'EF07HI15 — Discutir o conceito de escravidão moderna e suas diferenças em relação ao escravismo antigo e à servidão medieval.
EF07HI16 — Analisar os mecanismos e as dinâmicas do comércio de escravizados em suas diferentes fases.
EF08HI19 — Formular questionamentos sobre o legado da escravidão nas Américas, com base em fontes de diferentes naturezas.
EF08HI20 — Relacionar aspectos das estruturas sociais atuais com os legados da escravidão no Brasil e discutir a importância de ações afirmativas.
EF09HI03 — Identificar os mecanismos de inserção dos negros na sociedade brasileira pós-abolição e avaliar os seus resultados.'),
('Proclamação da República',
'EF08HI18 — Identificar as questões internas e externas sobre a atuação do Brasil na Guerra do Paraguai.
EF09HI01 — Descrever e contextualizar os principais aspectos sociais, culturais, econômicos e políticos da emergência da República no Brasil.
EF09HI02 — Caracterizar e compreender os ciclos da história republicana, identificando particularidades da história local e regional.')
) AS v(name, skills)
WHERE e.name = v.name
  AND e.bncc_skills IS NULL
  AND e.timeline_id = (SELECT id FROM timelines WHERE is_default = TRUE LIMIT 1);
