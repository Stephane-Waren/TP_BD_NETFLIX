--J'ai generer les insert-into a l'aide de l'IA comme vous avez dit qu'on pouvez le faire


-- =====================================================
-- Jeu de donnees pour bd_netflix (minimum 10 lignes par table,
-- sauf type_abonnement qui n'a que 3 valeurs possibles dans l'enum)
-- A executer APRES le script de creation des tables, sur une base vide.
-- Les id sont generes automatiquement (identity) :
-- l'ordre des insertions determine donc les id (1, 2, 3...).
-- =====================================================
set search_path to bd_netflix;

-- ---------- Tables sans cles etrangeres ----------

-- id : 1 Marc, 2 Sophie, 3 Karim, 4 Julie, 5 Etienne, 6 Amelie, 7 Moussa, 8 Chloe, 9 Lucas, 10 Linh
insert into utilisateur (nom, pseudo, email, mot_de_passe) values
                                                               ('Tremblay Marc',   'marcT',    'marc.tremblay@example.com',   'Mdp!Marc2024'),
                                                               ('Gagnon Sophie',   'sophieG',  'sophie.gagnon@example.com',   'Sophie#123'),
                                                               ('Benali Karim',    'karimB',   'karim.benali@example.com',    'K4rim_pass'),
                                                               ('Roy Julie',       'julieR',   'julie.roy@example.com',       'JulieRoy!99'),
                                                               ('Lavoie Étienne',  'etienneL', 'etienne.lavoie@example.com',  'Et1enne!Lv'),
                                                               ('Côté Amélie',     'amelieC',  'amelie.cote@example.com',     'Amelie_2025'),
                                                               ('Diallo Moussa',   'moussaD',  'moussa.diallo@example.com',   'Mou$$a77'),
                                                               ('Bouchard Chloé',  'chloeB',   'chloe.bouchard@example.com',  'Chloe#Bch1'),
                                                               ('Martin Lucas',    'lucasM',   'lucas.martin@example.com',    'LucasM!42'),
                                                               ('Nguyen Linh',     'linhN',    'linh.nguyen@example.com',     'L1nh_Ngy');

-- id : 1 STANDARD_AVEC_PUB, 2 STANDARD, 3 PREMIUM
-- (seulement 3 lignes : l'enum n'a que 3 valeurs)
insert into type_abonnement (type) values
                                       ('STANDARD_AVEC_PUB'),
                                       ('STANDARD'),
                                       ('PREMIUM');

-- id : 1 Comedie, 2 Drame, 3 Thriller, 4 Policier, 5 Fantastique, 6 Societe, 7 Action,
--      8 Horreur, 9 Science-fiction, 10 Animation, 11 Reflexion
insert into genre (nom, description) values
                                         ('Comédie',         'Contenus humoristiques et légers'),
                                         ('Drame',           'Histoires sérieuses centrées sur les personnages'),
                                         ('Thriller',        'Suspense et tension'),
                                         ('Policier',        'Enquêtes, crimes et mystères'),
                                         ('Fantastique',     'Éléments surnaturels ou magiques'),
                                         ('Société',         'Sujets de société, environnement et technologie'),
                                         ('Action',          'Combats, rythme soutenu'),
                                         ('Horreur',         'Peur, créatures et ambiance angoissante'),
                                         ('Science-fiction', 'Technologies futuristes, voyages dans le temps, autres dimensions'),
                                         ('Animation',       'Contenus réalisés en animation'),
                                         ('Réflexion',       'Énigmes et casse-têtes');

-- duree en minutes
-- id : 1 Glass Onion, 2 The Irishman, 3 Don't Look Up, 4 Red Notice, 5 Extraction,
--      6 Bird Box, 7 The Gray Man, 8 Enola Holmes, 9 Marriage Story, 10 All Quiet on the Western Front
insert into film (titre, description, duree, date_publication, age_moyen) values
                                                                              ('Glass Onion: A Knives Out Mystery', 'Le détective Benoit Blanc enquête sur une île grecque privée.', 139, '2022-12-23 00:00:00', 31),
                                                                              ('The Irishman',                      'Un tueur à gages revient sur sa vie au sein de la mafia.',      209, '2019-11-27 00:00:00', 46),
                                                                              ('Don''t Look Up',                    'Deux astronomes tentent d''alerter le monde d''une comète.',   138, '2021-12-24 00:00:00', 34),
                                                                              ('Red Notice',                        'Un profileur du FBI traque deux voleurs d''art rivaux.',        118, '2021-11-12 00:00:00', 29),
                                                                              ('Extraction',                        'Un mercenaire doit secourir le fils d''un baron de la drogue.', 116, '2020-04-24 00:00:00', 30),
                                                                              ('Bird Box',                          'Une mère fuit avec deux enfants, les yeux bandés, face à une menace invisible.', 124, '2018-12-21 00:00:00', 28),
                                                                              ('The Gray Man',                      'Un agent de la CIA est traqué par un ancien collègue.',         122, '2022-07-22 00:00:00', 32),
                                                                              ('Enola Holmes',                      'La jeune sœur de Sherlock Holmes part à la recherche de sa mère.', 123, '2020-09-23 00:00:00', 17),
                                                                              ('Marriage Story',                    'Un couple traverse un divorce difficile entre New York et Los Angeles.', 137, '2019-12-06 00:00:00', 38),
                                                                              ('All Quiet on the Western Front',    'Un jeune soldat allemand découvre l''horreur de la Première Guerre mondiale.', 148, '2022-10-28 00:00:00', 36);

-- id : 1 Wednesday, 2 Squid Game, 3 Stranger Things, 4 Arcane, 5 The Queen's Gambit,
--      6 Dark, 7 Adolescence, 8 Baby Reindeer, 9 Maid, 10 Unbelievable
insert into serie (titre, description, nbr_saison, date_publication, age_moyen) values
                                                                                    ('Wednesday',          'Wednesday Addams enquête sur des meurtres à l''académie Nevermore.', 2, '2022-11-23', 22),
                                                                                    ('Squid Game',         'Des joueurs endettés s''affrontent dans des jeux d''enfants mortels.', 3, '2021-09-17', 29),
                                                                                    ('Stranger Things',    'Des enfants affrontent des créatures venues d''une autre dimension.', 5, '2016-07-15', 21),
                                                                                    ('Arcane',             'Deux sœurs se retrouvent dans des camps opposés entre Piltover et Zaun.', 2, '2021-11-06', 24),
                                                                                    ('The Queen''s Gambit','Une orpheline devient une prodige des échecs.',                     1, '2020-10-23', 30),
                                                                                    ('Dark',               'La disparition d''un enfant révèle des voyages dans le temps.',      3, '2017-12-01', 31),
                                                                                    ('Adolescence',        'Un garçon de 13 ans est arrêté pour le meurtre d''une camarade.',    1, '2025-03-13', 37),
                                                                                    ('Baby Reindeer',      'Un humoriste est harcelé par une femme qu''il a aidée.',            1, '2024-04-11', 33),
                                                                                    ('Maid',               'Une jeune mère fuit une relation abusive et devient femme de ménage.', 1, '2021-10-01', 32),
                                                                                    ('Unbelievable',       'Deux enquêtrices traquent un violeur en série.',                    1, '2019-09-13', 35);

-- id : 1 Hades, 2 Oxenfree, 3 Monument Valley, 4 Into the Breach, 5 Immortality,
--      6 Kentucky Route Zero, 7 Spiritfarer, 8 Dead Cells, 9 Braid, 10 Before Your Eyes
-- (Hades : date de sortie sur Netflix ; les autres : date de sortie originale du jeu)
insert into jeu (titre, description, date_publication, age_moyen) values
                                                                      ('Hades',               'Roguelike : Zagreus tente de s''échapper des Enfers.',               '2024-03-19', 26),
                                                                      ('Oxenfree',            'Des adolescents ouvrent une faille surnaturelle sur une île.',       '2016-01-15', 23),
                                                                      ('Monument Valley',     'Guider une princesse dans des architectures impossibles.',           '2014-04-03', 19),
                                                                      ('Into the Breach',     'Stratégie au tour par tour : des robots défendent la Terre.',       '2018-02-27', 27),
                                                                      ('Immortality',         'Enquête à travers les rushs de films d''une actrice disparue.',      '2022-08-30', 33),
                                                                      ('Kentucky Route Zero', 'Un livreur emprunte une mystérieuse route souterraine.',            '2020-01-28', 31),
                                                                      ('Spiritfarer',         'Accompagner des esprits vers l''au-delà à bord d''un bateau.',        '2020-08-18', 21),
                                                                      ('Dead Cells',          'Action roguelite dans un château en perpétuel changement.',          '2018-08-07', 25),
                                                                      ('Braid',               'Jeu de plateforme où l''on manipule le temps.',                      '2008-08-06', 30),
                                                                      ('Before Your Eyes',    'Revivre une vie en clignant des yeux devant la caméra.',             '2021-04-08', 28);

-- duree en minutes
-- id : 1 The Social Dilemma, 2 Chasing Coral, 3 My Octopus Teacher, 4 Icarus,
--      5 A Life on Our Planet, 6 American Factory, 7 Seaspiracy, 8 13th, 9 The Great Hack, 10 Fyre
insert into documentaire (titre, description, duree, date_publication) values
                                                                           ('The Social Dilemma',                       'D''anciens employés de la tech parlent des dangers des réseaux sociaux.', 94,  '2020-09-09 00:00:00'),
                                                                           ('Chasing Coral',                            'Des plongeurs documentent la disparition des récifs coralliens.',         93,  '2017-07-14 00:00:00'),
                                                                           ('My Octopus Teacher',                       'Un cinéaste se lie d''amitié avec une pieuvre en Afrique du Sud.',          85,  '2020-09-07 00:00:00'),
                                                                           ('Icarus',                                   'Une enquête sur le dopage qui mène à un scandale d''État en Russie.',      121, '2017-08-04 00:00:00'),
                                                                           ('David Attenborough: A Life on Our Planet', 'David Attenborough raconte le déclin de la biodiversité.',                83,  '2020-10-04 00:00:00'),
                                                                           ('American Factory',                         'Une entreprise chinoise rouvre une usine dans l''Ohio.',                   110, '2019-08-21 00:00:00'),
                                                                           ('Seaspiracy',                               'Une enquête sur l''impact de la pêche industrielle sur les océans.',        89,  '2021-03-24 00:00:00'),
                                                                           ('13th',                                     'Le lien entre le 13e amendement et l''incarcération de masse aux États-Unis.', 100, '2016-10-07 00:00:00'),
                                                                           ('The Great Hack',                           'Le scandale Cambridge Analytica et l''exploitation des données.',           114, '2019-07-24 00:00:00'),
                                                                           ('Fyre: The Greatest Party That Never Happened', 'L''histoire du festival de luxe qui a tourné au fiasco.',              97,  '2019-01-18 00:00:00');

-- id : 1 Craig, 2 De Niro, 3 DiCaprio, 4 Lawrence, 5 Ortega, 6 Lee Jung-jae, 7 Harris,
--      8 Chalamet, 9 Streep, 10 Reynolds, 11 Johnson, 12 Gadot, 13 Hemsworth, 14 Bullock,
--      15 Gosling, 16 Evans, 17 de Armas, 18 Millie Bobby Brown, 19 Cavill, 20 Johansson,
--      21 Driver, 22 Kammerer, 23 Ryder, 24 Steinfeld, 25 Taylor-Joy, 26 Hofmann, 27 Graham,
--      28 Gadd, 29 Qualley, 30 Collette, 31 Vevers, 32 Foster, 33 Rodchenkov, 34 Attenborough,
--      35 Cao Dewang, 36 Tabrizi, 37 Angela Davis, 38 Kaiser, 39 Andy King
insert into acteur (nom) values
                             ('Daniel Craig'),
                             ('Robert De Niro'),
                             ('Leonardo DiCaprio'),
                             ('Jennifer Lawrence'),
                             ('Jenna Ortega'),
                             ('Lee Jung-jae'),
                             ('Tristan Harris'),
                             ('Timothée Chalamet'),
                             ('Meryl Streep'),
                             ('Ryan Reynolds'),
                             ('Dwayne Johnson'),
                             ('Gal Gadot'),
                             ('Chris Hemsworth'),
                             ('Sandra Bullock'),
                             ('Ryan Gosling'),
                             ('Chris Evans'),
                             ('Ana de Armas'),
                             ('Millie Bobby Brown'),
                             ('Henry Cavill'),
                             ('Scarlett Johansson'),
                             ('Adam Driver'),
                             ('Felix Kammerer'),
                             ('Winona Ryder'),
                             ('Hailee Steinfeld'),
                             ('Anya Taylor-Joy'),
                             ('Louis Hofmann'),
                             ('Stephen Graham'),
                             ('Richard Gadd'),
                             ('Margaret Qualley'),
                             ('Toni Collette'),
                             ('Richard Vevers'),
                             ('Craig Foster'),
                             ('Grigory Rodchenkov'),
                             ('David Attenborough'),
                             ('Cao Dewang'),
                             ('Ali Tabrizi'),
                             ('Angela Davis'),
                             ('Brittany Kaiser'),
                             ('Andy King');

-- id : 1 Johnson, 2 Scorsese, 3 McKay, 4 Burton, 5 Hwang, 6 Orlowski, 7 Kasavin,
--      8 Thurber, 9 Hargrave, 10 Bier, 11 Anthony Russo, 12 Joe Russo, 13 Bradbeer, 14 Baumbach,
--      15 Berger, 16 Matt Duffer, 17 Ross Duffer, 18 Charrue, 19 Delord, 20 Frank, 21 bo Odar,
--      22 Barantini, 23 Tofilska, 24 Wells, 25 Cholodenko, 26 Ehrlich, 27 Reed, 28 Fogel,
--      29 Fothergill, 30 Bognar, 31 Reichert, 32 Tabrizi, 33 DuVernay, 34 Amer, 35 Noujaim,
--      36 Chris Smith, 37 Krankel, 38 Ken Wong, 39 Justin Ma, 40 Barlow, 41 Elliott,
--      42 Guerin, 43 Benard, 44 Blow, 45 Parkes
insert into realisateur (nom) values
                                  ('Rian Johnson'),
                                  ('Martin Scorsese'),
                                  ('Adam McKay'),
                                  ('Tim Burton'),
                                  ('Hwang Dong-hyuk'),
                                  ('Jeff Orlowski'),
                                  ('Greg Kasavin'),
                                  ('Rawson Marshall Thurber'),
                                  ('Sam Hargrave'),
                                  ('Susanne Bier'),
                                  ('Anthony Russo'),
                                  ('Joe Russo'),
                                  ('Harry Bradbeer'),
                                  ('Noah Baumbach'),
                                  ('Edward Berger'),
                                  ('Matt Duffer'),
                                  ('Ross Duffer'),
                                  ('Pascal Charrue'),
                                  ('Arnaud Delord'),
                                  ('Scott Frank'),
                                  ('Baran bo Odar'),
                                  ('Philip Barantini'),
                                  ('Weronika Tofilska'),
                                  ('John Wells'),
                                  ('Lisa Cholodenko'),
                                  ('Pippa Ehrlich'),
                                  ('James Reed'),
                                  ('Bryan Fogel'),
                                  ('Alastair Fothergill'),
                                  ('Steven Bognar'),
                                  ('Julia Reichert'),
                                  ('Ali Tabrizi'),
                                  ('Ava DuVernay'),
                                  ('Karim Amer'),
                                  ('Jehane Noujaim'),
                                  ('Chris Smith'),
                                  ('Sean Krankel'),
                                  ('Ken Wong'),
                                  ('Justin Ma'),
                                  ('Sam Barlow'),
                                  ('Jake Elliott'),
                                  ('Nicolas Guérin'),
                                  ('Sébastien Benard'),
                                  ('Jonathan Blow'),
                                  ('Graham Parkes');

-- ---------- Tables avec cles etrangeres ----------

-- id : 1 Marc(A), 2 Leo(E), 3 Sophie(A), 4 Emma(J), 5 Karim(A), 6 Julie(A), 7 Noah(E),
--      8 Etienne(A), 9 Amelie(A), 10 Zoe(J), 11 Moussa(A), 12 Chloe(A), 13 Lucas(A),
--      14 Linh(A), 15 Mia(E)
insert into profil (categorie, titre, date_creation, id_utilisateur) values
                                                                         ('ADMIN',    'Marc',    '2023-01-10 18:30:00', 1),
                                                                         ('ENFANT',   'Léo',     '2023-01-12 09:15:00', 1),
                                                                         ('ADMIN',    'Sophie',  '2023-03-05 20:00:00', 2),
                                                                         ('JEUNESSE', 'Emma',    '2023-03-06 16:45:00', 2),
                                                                         ('ADMIN',    'Karim',   '2024-02-20 21:10:00', 3),
                                                                         ('ADMIN',    'Julie',   '2024-06-01 19:00:00', 4),
                                                                         ('ENFANT',   'Noah',    '2024-06-02 10:30:00', 4),
                                                                         ('ADMIN',    'Étienne', '2024-09-15 20:20:00', 5),
                                                                         ('ADMIN',    'Amélie',  '2025-01-08 19:05:00', 6),
                                                                         ('JEUNESSE', 'Zoé',     '2025-01-09 17:40:00', 6),
                                                                         ('ADMIN',    'Moussa',  '2025-04-22 22:00:00', 7),
                                                                         ('ADMIN',    'Chloé',   '2025-07-30 18:15:00', 8),
                                                                         ('ADMIN',    'Lucas',   '2025-11-02 21:30:00', 9),
                                                                         ('ADMIN',    'Linh',    '2026-02-14 20:00:00', 10),
                                                                         ('ENFANT',   'Mia',     '2026-02-15 11:00:00', 10);

insert into abonnement (date_abonnement, date_renouvellement, id_utilisateur, id_type_abonnement) values
                                                                                                      ('2023-01-10 18:00:00', '2027-01-10 18:00:00', 1, 3),   -- Marc    : PREMIUM
                                                                                                      ('2023-03-05 19:45:00', '2027-01-05 19:45:00', 2, 2),   -- Sophie  : STANDARD
                                                                                                      ('2024-02-20 21:00:00', '2026-12-20 21:00:00', 3, 1),   -- Karim   : STANDARD_AVEC_PUB
                                                                                                      ('2024-06-01 18:50:00', '2027-01-01 18:50:00', 4, 2),   -- Julie   : STANDARD
                                                                                                      ('2024-09-15 20:10:00', '2027-01-15 20:10:00', 5, 3),   -- Etienne : PREMIUM
                                                                                                      ('2025-01-08 19:00:00', '2027-01-08 19:00:00', 6, 2),   -- Amelie  : STANDARD
                                                                                                      ('2025-04-22 21:50:00', '2026-12-22 21:50:00', 7, 1),   -- Moussa  : STANDARD_AVEC_PUB
                                                                                                      ('2025-07-30 18:00:00', '2026-12-30 18:00:00', 8, 3),   -- Chloe   : PREMIUM
                                                                                                      ('2025-11-02 21:20:00', '2027-01-02 21:20:00', 9, 1),   -- Lucas   : STANDARD_AVEC_PUB
                                                                                                      ('2026-02-14 19:50:00', '2027-01-14 19:50:00', 10, 3);  -- Linh    : PREMIUM

-- Numeros de carte de TEST (non reels)
insert into paiement (type_carte, numero_carte, date_expiration, id_utilisateur) values
                                                                                     ('VISA',       '4111111111111111', '2028-05-31', 1),
                                                                                     ('MASTERCARD', '5555555555554444', '2027-09-30', 2),
                                                                                     ('VISA',       '4012888888881881', '2029-01-31', 3),
                                                                                     ('MASTERCARD', '5105105105105100', '2028-11-30', 4),
                                                                                     ('VISA',       '4242424242424242', '2029-06-30', 5),
                                                                                     ('MASTERCARD', '5200828282828210', '2028-03-31', 6),
                                                                                     ('VISA',       '4000056655665556', '2027-12-31', 7),
                                                                                     ('MASTERCARD', '2223003122003222', '2030-02-28', 8),
                                                                                     ('VISA',       '4222222222222',    '2028-08-31', 9),
                                                                                     ('MASTERCARD', '5454545454545454', '2029-10-31', 10);

-- id : 1 Wed S1, 2 Wed S2, 3 SG S1, 4 SG S2, 5 SG S3,
--      6-10 Stranger Things S1-S5, 11-12 Arcane S1-S2, 13 Queen's Gambit S1,
--      14-16 Dark S1-S3, 17 Adolescence S1, 18 Baby Reindeer S1, 19 Maid S1, 20 Unbelievable S1
insert into saison (numero, nbr_episode, id_serie) values
                                                       (1, 8, 1),
                                                       (2, 8, 1),
                                                       (1, 9, 2),
                                                       (2, 7, 2),
                                                       (3, 6, 2),
                                                       (1, 8, 3),
                                                       (2, 9, 3),
                                                       (3, 8, 3),
                                                       (4, 9, 3),
                                                       (5, 8, 3),
                                                       (1, 9, 4),
                                                       (2, 9, 4),
                                                       (1, 7, 5),
                                                       (1, 10, 6),
                                                       (2, 8, 6),
                                                       (3, 8, 6),
                                                       (1, 4, 7),
                                                       (1, 7, 8),
                                                       (1, 10, 9),
                                                       (1, 8, 10);

-- Durees en minutes (approximatives)
insert into episode (titre, description, numero, numero_saison, duree, id_saison) values
                                                                                      ('Wednesday''s Child Is Full of Woe',          'Wednesday arrive à l''académie Nevermore.',       1, 1, 59, 1),
                                                                                      ('Woe Is the Loneliest Number',                'Wednesday enquête sur le monstre de la forêt.',   2, 1, 49, 1),
                                                                                      ('Friend or Woe',                              'Une fête révèle un secret de famille.',          3, 1, 53, 1),
                                                                                      ('Here We Woe Again',                          'Retour à Nevermore pour une nouvelle année.',    1, 2, 60, 2),
                                                                                      ('Red Light, Green Light',                     'Gi-hun accepte de participer à un jeu étrange.', 1, 1, 60, 3),
                                                                                      ('Hell',                                       'Les joueurs votent pour quitter le jeu.',        2, 1, 62, 3),
                                                                                      ('Bread and Lottery',                          'Gi-hun cherche à retrouver le recruteur.',       1, 2, 66, 4),
                                                                                      ('Chapter One: The Vanishing of Will Byers',   'Will disparaît en rentrant chez lui à vélo.',     1, 1, 47, 6),
                                                                                      ('Chapter Two: The Weirdo on Maple Street',    'Les garçons cachent une fille mystérieuse.',      2, 1, 55, 6),
                                                                                      ('Welcome to the Playground',                  'Vi et Powder grandissent dans les rues de Zaun.', 1, 1, 41, 11),
                                                                                      ('Openings',                                   'Beth découvre les échecs à l''orphelinat.',       1, 1, 59, 13),
                                                                                      ('Episode 1',                                  'La police arrête Jamie chez lui au petit matin.', 1, 1, 65, 17);

-- ---------- Associations ----------

-- Profils (les profils ENFANT n'ont que des contenus adaptes)
insert into profil_film (id_profil, id_film) values
                                                 (1, 1), (1, 3), (3, 2), (5, 1), (5, 2), (6, 3),
                                                 (4, 8), (10, 8), (8, 5), (8, 7), (9, 9), (11, 4), (11, 10), (12, 6), (13, 7), (14, 9), (14, 10);

insert into profil_serie (id_profil, id_serie) values
                                                   (1, 2), (3, 2), (4, 1), (5, 2), (6, 1),
                                                   (4, 3), (10, 1), (10, 3), (10, 4), (8, 6), (9, 5), (11, 7), (12, 8), (13, 2), (14, 9), (14, 10);

insert into profil_documentaire (id_profil, id_documentaire) values
                                                                 (2, 2), (3, 1), (6, 1), (7, 2),
                                                                 (2, 3), (7, 5), (15, 3), (15, 5), (9, 4), (12, 10), (13, 7), (14, 8);

insert into profil_jeu (id_profil, id_jeu) values
                                               (4, 1), (5, 1),
                                               (2, 3), (7, 7), (15, 3), (10, 7), (8, 4), (11, 8), (13, 9), (14, 6), (12, 5), (9, 10);

-- Realisateurs
insert into realisateur_film (id_realisateur, id_film) values
                                                           (1, 1), (2, 2), (3, 3),
                                                           (8, 4), (9, 5), (10, 6), (11, 7), (12, 7), (13, 8), (14, 9), (15, 10);

insert into realisateur_serie (id_realisateur, id_serie) values
                                                             (4, 1), (5, 2),
                                                             (16, 3), (17, 3), (18, 4), (19, 4), (20, 5), (21, 6), (22, 7), (23, 8), (24, 9), (25, 10);

insert into realisateur_documentaire (id_realisateur, id_documentaire) values
                                                                           (6, 1), (6, 2),
                                                                           (26, 3), (27, 3), (28, 4), (29, 5), (30, 6), (31, 6), (32, 7), (33, 8), (34, 9), (35, 9), (36, 10);

insert into realisateur_jeu (id_realisateur, id_jeu) values
                                                         (7, 1),
                                                         (37, 2), (38, 3), (39, 4), (40, 5), (41, 6), (42, 7), (43, 8), (44, 9), (45, 10);

-- Genres
insert into genre_film (id_genre, id_film) values
                                               (1, 1), (4, 1),    -- Glass Onion : Comedie, Policier
                                               (2, 2), (4, 2),    -- The Irishman : Drame, Policier
                                               (1, 3), (6, 3),    -- Don't Look Up : Comedie, Societe
                                               (7, 4), (1, 4),    -- Red Notice : Action, Comedie
                                               (7, 5), (3, 5),    -- Extraction : Action, Thriller
                                               (8, 6), (9, 6),    -- Bird Box : Horreur, Science-fiction
                                               (7, 7), (3, 7),    -- The Gray Man : Action, Thriller
                                               (4, 8),            -- Enola Holmes : Policier
                                               (2, 9),            -- Marriage Story : Drame
                                               (2, 10), (7, 10);  -- All Quiet on the Western Front : Drame, Action

insert into genre_serie (id_genre, id_serie) values
                                                 (5, 1), (1, 1),    -- Wednesday : Fantastique, Comedie
                                                 (3, 2), (2, 2),    -- Squid Game : Thriller, Drame
                                                 (9, 3), (8, 3),    -- Stranger Things : Science-fiction, Horreur
                                                 (10, 4), (5, 4),   -- Arcane : Animation, Fantastique
                                                 (2, 5),            -- The Queen's Gambit : Drame
                                                 (9, 6), (3, 6),    -- Dark : Science-fiction, Thriller
                                                 (2, 7), (4, 7),    -- Adolescence : Drame, Policier
                                                 (2, 8), (3, 8),    -- Baby Reindeer : Drame, Thriller
                                                 (2, 9),            -- Maid : Drame
                                                 (4, 10), (2, 10);  -- Unbelievable : Policier, Drame

insert into genre_documentaire (id_genre, id_documentaire) values
                                                               (6, 1), (6, 2), (6, 3), (6, 4), (4, 4), (6, 5), (6, 6), (6, 7), (6, 8), (6, 9), (6, 10);

insert into genre_jeu (id_genre, id_jeu) values
                                             (7, 1), (5, 1),    -- Hades : Action, Fantastique
                                             (5, 2), (3, 2),    -- Oxenfree : Fantastique, Thriller
                                             (11, 3),           -- Monument Valley : Reflexion
                                             (11, 4), (9, 4),   -- Into the Breach : Reflexion, Science-fiction
                                             (3, 5), (4, 5),    -- Immortality : Thriller, Policier
                                             (2, 6), (5, 6),    -- Kentucky Route Zero : Drame, Fantastique
                                             (2, 7), (5, 7),    -- Spiritfarer : Drame, Fantastique
                                             (7, 8),            -- Dead Cells : Action
                                             (11, 9),           -- Braid : Reflexion
                                             (2, 10);           -- Before Your Eyes : Drame

-- Acteurs
insert into acteur_film (id_acteur, id_film) values
                                                 (1, 1), (2, 2), (3, 3), (4, 3),
                                                 (8, 3), (9, 3), (10, 4), (11, 4), (12, 4), (13, 5), (14, 6), (15, 7), (16, 7), (17, 7),
                                                 (18, 8), (19, 8), (20, 9), (21, 9), (22, 10);

insert into acteur_serie (id_acteur, id_serie) values
                                                   (5, 1), (6, 2),
                                                   (18, 3), (23, 3), (24, 4), (25, 5), (26, 6), (27, 7), (28, 8), (29, 9), (30, 10);

insert into acteur_documentaire (id_acteur, id_documentaire) values
                                                                 (7, 1),
                                                                 (31, 2), (32, 3), (33, 4), (34, 5), (35, 6), (36, 7), (37, 8), (38, 9), (39, 10);

-- =====================================================
-- ENRICHISSEMENT : plusieurs acteurs par film / serie / documentaire,
-- saisons completes d'episodes, realisateurs supplementaires,
-- et plus de contenus lies aux profils.
-- (les id continuent a la suite des precedents)
-- =====================================================

-- ---------- Nouveaux acteurs (id 40 a 106) ----------
-- 40-62 : films / 63-98 : series / 99-106 : documentaires
insert into acteur (nom) values
                             ('Edward Norton'),          -- 40 Glass Onion
                             ('Janelle Monáe'),          -- 41 Glass Onion
                             ('Kate Hudson'),            -- 42 Glass Onion
                             ('Dave Bautista'),          -- 43 Glass Onion
                             ('Al Pacino'),              -- 44 The Irishman
                             ('Joe Pesci'),              -- 45 The Irishman
                             ('Jonah Hill'),             -- 46 Don't Look Up
                             ('Cate Blanchett'),         -- 47 Don't Look Up
                             ('Golshifteh Farahani'),    -- 48 Extraction
                             ('David Harbour'),          -- 49 Extraction + Stranger Things
                             ('Trevante Rhodes'),        -- 50 Bird Box
                             ('John Malkovich'),         -- 51 Bird Box
                             ('Sarah Paulson'),          -- 52 Bird Box
                             ('Regé-Jean Page'),         -- 53 The Gray Man
                             ('Billy Bob Thornton'),     -- 54 The Gray Man
                             ('Sam Claflin'),            -- 55 Enola Holmes
                             ('Helena Bonham Carter'),   -- 56 Enola Holmes
                             ('Louis Partridge'),        -- 57 Enola Holmes
                             ('Laura Dern'),             -- 58 Marriage Story
                             ('Alan Alda'),              -- 59 Marriage Story
                             ('Ray Liotta'),             -- 60 Marriage Story
                             ('Albrecht Schuch'),        -- 61 All Quiet on the Western Front
                             ('Daniel Brühl'),           -- 62 All Quiet on the Western Front
                             ('Catherine Zeta-Jones'),   -- 63 Wednesday
                             ('Luis Guzmán'),            -- 64 Wednesday
                             ('Gwendoline Christie'),    -- 65 Wednesday
                             ('Emma Myers'),             -- 66 Wednesday
                             ('Christina Ricci'),        -- 67 Wednesday
                             ('Park Hae-soo'),           -- 68 Squid Game
                             ('Wi Ha-joon'),             -- 69 Squid Game
                             ('Jung Ho-yeon'),           -- 70 Squid Game
                             ('Lee Byung-hun'),          -- 71 Squid Game
                             ('Gong Yoo'),               -- 72 Squid Game
                             ('Finn Wolfhard'),          -- 73 Stranger Things
                             ('Gaten Matarazzo'),        -- 74 Stranger Things
                             ('Caleb McLaughlin'),       -- 75 Stranger Things
                             ('Noah Schnapp'),           -- 76 Stranger Things
                             ('Sadie Sink'),             -- 77 Stranger Things
                             ('Joe Keery'),              -- 78 Stranger Things
                             ('Ella Purnell'),           -- 79 Arcane (voix)
                             ('Katie Leung'),            -- 80 Arcane (voix)
                             ('Kevin Alejandro'),        -- 81 Arcane (voix)
                             ('Harry Lloyd'),            -- 82 Arcane (voix)
                             ('Thomas Brodie-Sangster'), -- 83 The Queen's Gambit
                             ('Bill Camp'),              -- 84 The Queen's Gambit
                             ('Marielle Heller'),        -- 85 The Queen's Gambit
                             ('Lisa Vicari'),            -- 86 Dark
                             ('Oliver Masucci'),         -- 87 Dark
                             ('Jördis Triebel'),         -- 88 Dark
                             ('Erin Doherty'),           -- 89 Adolescence
                             ('Ashley Walters'),         -- 90 Adolescence
                             ('Christine Tremarco'),     -- 91 Adolescence
                             ('Jessica Gunning'),        -- 92 Baby Reindeer
                             ('Nava Mau'),               -- 93 Baby Reindeer
                             ('Andie MacDowell'),        -- 94 Maid
                             ('Nick Robinson'),          -- 95 Maid
                             ('Anika Noni Rose'),        -- 96 Maid
                             ('Merritt Wever'),          -- 97 Unbelievable
                             ('Kaitlyn Dever'),          -- 98 Unbelievable
                             ('Justin Rosenstein'),      -- 99 The Social Dilemma
                             ('Shoshana Zuboff'),        -- 100 The Social Dilemma
                             ('Zack Rago'),              -- 101 Chasing Coral
                             ('Bryan Fogel'),            -- 102 Icarus (aussi realisateur)
                             ('David Carroll'),          -- 103 The Great Hack
                             ('Carole Cadwalladr'),      -- 104 The Great Hack
                             ('Bryan Stevenson'),        -- 105 13th
                             ('Billy McFarland');        -- 106 Fyre

insert into acteur_film (id_acteur, id_film) values
                                                 (40, 1), (41, 1), (42, 1), (43, 1),   -- Glass Onion
                                                 (44, 2), (45, 2),                     -- The Irishman
                                                 (46, 3), (47, 3),                     -- Don't Look Up
                                                 (48, 5), (49, 5),                     -- Extraction
                                                 (50, 6), (51, 6), (52, 6),            -- Bird Box
                                                 (53, 7), (54, 7),                     -- The Gray Man
                                                 (55, 8), (56, 8), (57, 8),            -- Enola Holmes
                                                 (58, 9), (59, 9), (60, 9),            -- Marriage Story
                                                 (61, 10), (62, 10);                   -- All Quiet on the Western Front

insert into acteur_serie (id_acteur, id_serie) values
                                                   (63, 1), (64, 1), (65, 1), (66, 1), (67, 1),           -- Wednesday
                                                   (68, 2), (69, 2), (70, 2), (71, 2), (72, 2),           -- Squid Game
                                                   (49, 3), (73, 3), (74, 3), (75, 3), (76, 3), (77, 3), (78, 3),  -- Stranger Things
                                                   (79, 4), (80, 4), (81, 4), (82, 4),                    -- Arcane
                                                   (83, 5), (84, 5), (85, 5),                             -- The Queen's Gambit
                                                   (86, 6), (87, 6), (88, 6),                             -- Dark
                                                   (89, 7), (90, 7), (91, 7),                             -- Adolescence
                                                   (92, 8), (93, 8),                                      -- Baby Reindeer
                                                   (94, 9), (95, 9), (96, 9),                             -- Maid
                                                   (97, 10), (98, 10);                                    -- Unbelievable

insert into acteur_documentaire (id_acteur, id_documentaire) values
                                                                 (99, 1), (100, 1),     -- The Social Dilemma
                                                                 (101, 2),              -- Chasing Coral
                                                                 (102, 4),              -- Icarus
                                                                 (105, 8),              -- 13th
                                                                 (103, 9), (104, 9),    -- The Great Hack
                                                                 (106, 10);             -- Fyre

-- ---------- Nouveaux realisateurs (id 46 a 49) ----------
insert into realisateur (nom) values
                                  ('Gandja Monteiro'),       -- 46 Wednesday
                                  ('James Marshall'),        -- 47 Wednesday
                                  ('Shawn Levy'),            -- 48 Stranger Things
                                  ('Josephine Bornebusch');  -- 49 Baby Reindeer

insert into realisateur_serie (id_realisateur, id_serie) values
                                                             (46, 1), (47, 1), (48, 3), (49, 8);

-- ---------- Episodes : saisons completes (id 13 a 47) ----------
-- Durees en minutes (approximatives)
insert into episode (titre, description, numero, numero_saison, duree, id_saison) values
-- Wednesday saison 1 (episodes 4 a 8)
('Woe What a Night',                        'Le bal de la Rave''N tourne mal.',                       4, 1, 50, 1),
('You Reap What You Woe',                   'La famille Addams vient rendre visite à Wednesday.',    5, 1, 51, 1),
('Quid Pro Woe',                            'Wednesday tente de communiquer avec un ancêtre.',       6, 1, 49, 1),
('If You Don''t Woe Me by Now',             'Wednesday se rapproche de l''identité du monstre.',     7, 1, 56, 1),
('A Murder of Woes',                        'Le monstre est démasqué lors d''un affrontement final.', 8, 1, 50, 1),
-- Squid Game saison 1 (episodes 3 a 9)
('The Man with the Umbrella',               'Les joueurs affrontent l''épreuve du biscuit.',          3, 1, 54, 3),
('Stick to the Team',                       'Une épreuve de tir à la corde oppose les équipes.',     4, 1, 55, 3),
('A Fair World',                            'Un trafic d''organes est découvert dans le jeu.',        5, 1, 52, 3),
('Gganbu',                                  'Les joueurs s''affrontent deux par deux aux billes.',    6, 1, 62, 3),
('VIPS',                                    'Des invités fortunés assistent à l''épreuve du pont.',   7, 1, 58, 3),
('Front Man',                               'Le policier infiltré découvre l''identité du Front Man.', 8, 1, 32, 3),
('One Lucky Day',                           'La finale oppose les deux derniers joueurs.',           9, 1, 56, 3),
-- Stranger Things saison 1 (episodes 3 a 8)
('Chapter Three: Holly, Jolly',             'Joyce pense que Will communique par les lumières.',     3, 1, 51, 6),
('Chapter Four: The Body',                  'Un corps est retrouvé dans la carrière.',               4, 1, 50, 6),
('Chapter Five: The Flea and the Acrobat',  'Les garçons cherchent un passage vers l''autre monde.',  5, 1, 52, 6),
('Chapter Six: The Monster',                'Nancy et Jonathan traquent la créature.',               6, 1, 46, 6),
('Chapter Seven: The Bathtub',              'Eleven tente de retrouver Will dans un bain isolant.',  7, 1, 41, 6),
('Chapter Eight: The Upside Down',          'Joyce et Hopper entrent dans le monde à l''envers.',     8, 1, 54, 6),
-- Arcane saison 1 (episodes 2 a 9)
('Some Mysteries Are Better Left Unsolved', 'Jayce est banni après une expérience interdite.',       2, 1, 40, 11),
('The Base Violence Necessary for Change',  'Un affrontement change le destin de Vi et Powder.',     3, 1, 43, 11),
('Happy Progress Day!',                     'Piltover célèbre ses inventions, Jinx prépare un vol.', 4, 1, 41, 11),
('Everybody Wants to Be My Enemy',          'Caitlyn descend dans les bas-fonds avec Vi.',           5, 1, 40, 11),
('When These Walls Come Tumbling Down',     'Vi et Jinx se retrouvent face à face.',                 6, 1, 40, 11),
('The Boy Savior',                          'Ekko affronte Jinx pendant que Viktor tombe malade.',   7, 1, 42, 11),
('Oil and Water',                           'Le Conseil prépare une offensive contre Zaun.',         8, 1, 40, 11),
('The Monster You Created',                 'Jinx fait un choix aux conséquences irréversibles.',    9, 1, 43, 11),
-- The Queen's Gambit (episodes 2 a 7)
('Exchanges',                               'Beth est adoptée et dispute son premier tournoi.',      2, 1, 65, 13),
('Doubled Pawns',                           'Beth participe au championnat des États-Unis.',         3, 1, 46, 13),
('Middle Game',                             'Beth part jouer un tournoi à Mexico.',                  4, 1, 48, 13),
('Fork',                                    'Beth s''entraîne avec un ancien rival.',                  5, 1, 48, 13),
('Adjournment',                             'Après un échec à Paris, Beth sombre.',                  6, 1, 60, 13),
('End Game',                                'Beth affronte le champion du monde à Moscou.',          7, 1, 67, 13),
-- Adolescence (episodes 2 a 4)
('Episode 2',                               'Les enquêteurs se rendent dans l''école de Jamie.',      2, 1, 52, 17),
('Episode 3',                               'Une psychologue s''entretient avec Jamie.',              3, 1, 52, 17),
('Episode 4',                               'La famille de Jamie tente de surmonter le drame.',      4, 1, 60, 17);

-- ---------- Plus de contenus lies aux profils ADMIN ----------
insert into profil_film (id_profil, id_film) values
                                                 (1, 7), (3, 9), (6, 1), (9, 10), (12, 7), (13, 5);

insert into profil_serie (id_profil, id_serie) values
                                                   (1, 3), (1, 6), (3, 5), (5, 4), (6, 9), (8, 2), (9, 7), (11, 6), (12, 3), (13, 4);