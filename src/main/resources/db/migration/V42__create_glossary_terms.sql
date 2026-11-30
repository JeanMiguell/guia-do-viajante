-- Dicionário do viajante: palavras difíceis dos textos, com explicação curta.
-- Cada linha do tempo tem o seu; o professor pode editar.

CREATE TABLE glossary_terms (
    id UUID PRIMARY KEY,
    created_date_at TIMESTAMP NOT NULL,
    updated_date_at TIMESTAMP NOT NULL,
    timeline_id UUID NOT NULL REFERENCES timelines(id) ON DELETE CASCADE,
    term VARCHAR(100) NOT NULL,
    definition VARCHAR(500) NOT NULL
);

CREATE UNIQUE INDEX uk_glossary_timeline_term ON glossary_terms (timeline_id, lower(term));

-- Termos da linha do tempo padrão (palavras que aparecem nos textos dos eventos).
INSERT INTO glossary_terms (id, created_date_at, updated_date_at, timeline_id, term, definition)
SELECT gen_random_uuid(), NOW(), NOW(), t.id, v.term, v.definition
FROM timelines t
CROSS JOIN (VALUES
    ('Colônia', 'Território dominado e governado por outro país, que fica longe dali. O Brasil foi colônia de Portugal de 1500 até 1822.'),
    ('Metrópole', 'O país que domina e governa uma colônia. Para o Brasil, a metrópole era Portugal.'),
    ('Coroa', 'Jeito de falar do governo do rei. Quando o texto diz "a Coroa decidiu", quer dizer que o rei e seu governo decidiram.'),
    ('Pacto colonial', 'Regra em que a colônia só podia vender e comprar da metrópole. Assim, Portugal ganhava com tudo o que o Brasil produzia.'),
    ('Pau-brasil', 'Árvore de madeira avermelhada que dava uma tinta muito procurada na Europa. Foi o primeiro produto que os portugueses levaram daqui e deu nome ao país.'),
    ('Caravela', 'Barco a vela usado pelos portugueses nas grandes viagens pelo oceano, no tempo das navegações.'),
    ('Especiaria', 'Temperos vindos do Oriente, como pimenta, canela e cravo. Valiam muito dinheiro na Europa e motivaram as grandes navegações.'),
    ('Tupi', 'Grupo de povos indígenas que vivia em grande parte do litoral quando os portugueses chegaram. Muitas palavras do nosso português vêm da língua tupi.'),
    ('Capitania hereditária', 'Grande faixa de terra que o rei de Portugal dava a uma pessoa para ocupar e explorar. Era hereditária porque passava de pai para filho.'),
    ('Donatário', 'A pessoa que recebia uma capitania do rei. Ele tinha que povoar, proteger e fazer a terra dar lucro.'),
    ('Sesmaria', 'Pedaço de terra que o donatário entregava a alguém para plantar e cuidar.'),
    ('Governo-geral', 'Governo criado por Portugal em 1548 para comandar toda a colônia a partir de Salvador, porque as capitanias sozinhas não davam conta.'),
    ('Jesuíta', 'Padre de um grupo religioso católico que veio ao Brasil para ensinar a religião cristã aos indígenas e fundar escolas.'),
    ('Engenho', 'Fazenda onde se plantava cana e se fabricava açúcar. O nome também é usado para a máquina que moía a cana.'),
    ('Escravizado', 'Pessoa obrigada a trabalhar sem salário e sem liberdade. Usamos "escravizado" em vez de "escravo" para lembrar que ninguém nasce escravo: alguém tirou a liberdade dessa pessoa.'),
    ('Quilombo', 'Comunidade formada por pessoas escravizadas que fugiram e passaram a viver livres. O mais famoso foi o Quilombo dos Palmares.'),
    ('Alforria', 'Documento que dava a liberdade a uma pessoa escravizada. Às vezes ela mesma juntava dinheiro para comprar a sua alforria.'),
    ('Liberto', 'Pessoa que tinha sido escravizada e conseguiu a liberdade.'),
    ('Companhia das Índias Ocidentais', 'Empresa holandesa de comércio que organizou a invasão do Nordeste brasileiro para controlar a produção de açúcar.'),
    ('Insurreição Pernambucana', 'Luta dos moradores de Pernambuco, entre 1645 e 1654, que expulsou os holandeses do Nordeste.'),
    ('Bandeirante', 'Homem que partia de São Paulo em expedições pelo interior do Brasil para procurar ouro e capturar indígenas.'),
    ('Mineração', 'Trabalho de tirar ouro e pedras preciosas da terra e dos rios. No século XVIII, foi a atividade mais importante de Minas Gerais.'),
    ('Emboaba', 'Nome dado pelos paulistas aos forasteiros que chegaram às minas de ouro. A briga entre eles virou a Guerra dos Emboabas.'),
    ('Quinto', 'Imposto que levava para a Coroa a quinta parte (20%) de todo o ouro encontrado.'),
    ('Derrama', 'Cobrança forçada de impostos atrasados, feita na casa das pessoas. O medo da derrama ajudou a começar a Inconfidência Mineira.'),
    ('Inconfidência', 'Falta de lealdade ao rei. Os portugueses chamaram de Inconfidência Mineira o plano de libertar Minas Gerais do domínio de Portugal.'),
    ('Conjuração', 'Plano secreto feito por um grupo de pessoas contra o governo. A Inconfidência Mineira também é chamada de Conjuração Mineira.'),
    ('Barroco', 'Estilo de arte cheio de detalhes, curvas e dourado. Aparece nas igrejas de Minas Gerais e nas esculturas de Aleijadinho.'),
    ('Irmandade', 'Grupo religioso de pessoas que se ajudavam e construíam igrejas. Havia irmandades de negros, como a de Nossa Senhora do Rosário.'),
    ('Corte', 'O rei, a sua família e as pessoas importantes que viviam e trabalhavam com eles.'),
    ('Abertura dos portos', 'Decisão de 1808 que deixou o Brasil comerciar com outros países, e não só com Portugal.'),
    ('Reino Unido', 'Em 1815, o Brasil deixou de ser colônia e virou Reino Unido a Portugal e Algarves, com a mesma importância de Portugal.'),
    ('Monarquia', 'Forma de governo em que quem manda é um rei ou imperador, e o poder passa de pai para filho.'),
    ('Império', 'Nome do Brasil depois da Independência, quando era governado por um imperador: primeiro D. Pedro I e depois D. Pedro II.'),
    ('Imperador', 'Chefe de um império. O Brasil teve dois: D. Pedro I e D. Pedro II.'),
    ('Regente', 'Pessoa que governa no lugar do rei ou do imperador, quando ele é criança ou está longe.'),
    ('Constituição', 'Lei mais importante de um país. Ela diz como o governo funciona e quais são os direitos das pessoas.'),
    ('Abolicionista', 'Pessoa que lutava pelo fim da escravidão.'),
    ('Lei do Ventre Livre', 'Lei de 1871 que dizia que os filhos de mulheres escravizadas nasceriam livres.'),
    ('Lei dos Sexagenários', 'Lei de 1885 que libertava as pessoas escravizadas com mais de 60 anos. Poucas chegavam a essa idade.'),
    ('Lei Áurea', 'Lei assinada pela Princesa Isabel em 13 de maio de 1888 que acabou com a escravidão no Brasil.'),
    ('Imigrante', 'Pessoa que sai do seu país para morar e trabalhar em outro. Muitos italianos vieram trabalhar nas fazendas de café.'),
    ('República', 'Forma de governo em que o chefe do país é escolhido por um tempo e não herda o cargo. O Brasil é república desde 1889.'),
    ('Marechal', 'Posto mais alto do Exército. O Marechal Deodoro da Fonseca proclamou a República.')
) AS v(term, definition)
WHERE t.is_default = TRUE
ON CONFLICT DO NOTHING;
