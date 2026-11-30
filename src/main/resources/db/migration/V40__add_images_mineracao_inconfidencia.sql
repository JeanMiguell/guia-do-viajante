-- Imagens do evento 'Mineração e Inconfidência Mineira' (criado na V39 sem fotos).
-- As URLs foram cadastradas pela edição da linha do tempo e copiadas daqui.
-- Casa por nome do evento, título da unidade e título da página (ids mudam entre bancos)
-- e só preenche onde a imagem ainda está vazia: no banco em que as fotos já foram
-- cadastradas, nada muda.

UPDATE history_events e
SET image_url = 'https://res.cloudinary.com/dwirkp1qv/image/upload/v1794526654/oui5xkc5rt2lvvajcmdk.png'
FROM timelines t
WHERE t.id = e.timeline_id
  AND t.is_default = TRUE
  AND e.name = 'Mineração e Inconfidência Mineira'
  AND (e.image_url IS NULL OR e.image_url = '');

UPDATE unit_contents c
SET image_url = v.url
FROM (VALUES
    ('A Descoberta do Ouro',    'O ouro nas Minas Gerais',        'https://res.cloudinary.com/dwirkp1qv/image/upload/v1794519115/fqo1i7xwcugappfohxac.png'),
    ('A Descoberta do Ouro',    'Bandeirantes e povos indígenas', 'https://res.cloudinary.com/dwirkp1qv/image/upload/v1794518945/qyjud5rsvtbjshakohdi.png'),
    ('A Descoberta do Ouro',    'A Guerra dos Emboabas',          'https://res.cloudinary.com/dwirkp1qv/image/upload/v1794518973/uaqnkox65vgeijethp9d.png'),
    ('A Descoberta do Ouro',    'O trabalho nas minas',           'https://res.cloudinary.com/dwirkp1qv/image/upload/v1794519173/zpknjgalj8zvgwp3fo97.png'),
    ('A Sociedade do Ouro',     'Vilas e cidades',                'https://res.cloudinary.com/dwirkp1qv/image/upload/v1794523559/fjh1zt6b2tbvuyzpj4fb.png'),
    ('A Sociedade do Ouro',     'Impostos e controle da Coroa',   'https://res.cloudinary.com/dwirkp1qv/image/upload/v1794523607/kx7u4p7sef6x7nalf5vq.png'),
    ('A Sociedade do Ouro',     'Arte e fé nas Minas',            'https://res.cloudinary.com/dwirkp1qv/image/upload/v1794523628/xmg1uk1tpug9byngu0vm.png'),
    ('A Sociedade do Ouro',     'Libertos na sociedade mineira',  'https://res.cloudinary.com/dwirkp1qv/image/upload/v1794523653/gdqmeprfhl7uwwbckoos.png'),
    ('A Inconfidência Mineira', 'A crise do ouro',                'https://res.cloudinary.com/dwirkp1qv/image/upload/v1794524255/gnq6c367yvyl8obnfetc.png'),
    ('A Inconfidência Mineira', 'Os inconfidentes',               'https://res.cloudinary.com/dwirkp1qv/image/upload/v1794524272/ely1fogjcwaktrzkekqq.png'),
    ('A Inconfidência Mineira', 'A denúncia e Tiradentes',        'https://res.cloudinary.com/dwirkp1qv/image/upload/v1794524290/k5tkywijpvytilu3bxm2.png'),
    ('A Inconfidência Mineira', 'O legado da Inconfidência',      'https://res.cloudinary.com/dwirkp1qv/image/upload/v1794524307/dbwmq7fdjvzj6okmbiht.png')
) AS v(unidade, pagina, url),
     units u,
     history_events e,
     timelines t
WHERE u.id = c.unit_id
  AND e.id = u.history_event_id
  AND t.id = e.timeline_id
  AND t.is_default = TRUE
  AND e.name = 'Mineração e Inconfidência Mineira'
  AND u.title = v.unidade
  AND c.title = v.pagina
  AND (c.image_url IS NULL OR c.image_url = '');
