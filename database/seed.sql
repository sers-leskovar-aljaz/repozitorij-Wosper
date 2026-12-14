-- eUrnik: vzorčni podatki. Uvozi PO schema.sql.
SET NAMES utf8mb4;

INSERT INTO sole (id_sola, naziv, kraj) VALUES
 (1, 'III. gimnazija Maribor', 'Maribor'),
 (2, 'Srednja elektro-računalniška šola Maribor', 'Maribor');

INSERT INTO razredi (id_razred, id_sola, oznaka) VALUES
 (1, 1, '3.A'),
 (2, 1, '3.DR'),
 (3, 2, '2.AR');   -- namenoma brez ur: test "ni zadetkov"

INSERT INTO predmeti (id_predmet, kratica, naziv) VALUES
 (1, 'MAT', 'Matematika'),
 (2, 'SLO', 'Slovenščina'),
 (3, 'ANG', 'Angleščina'),
 (4, 'USP', 'Upravljanje s podatki'),
 (5, 'ŠVZ', 'Športna vzgoja');

INSERT INTO ucitelji (id_ucitelj, ime, priimek) VALUES
 (1, 'Dušan', 'Fugina'),
 (2, 'Sergej', 'Lah'),
 (3, 'Petra', 'Zupan'),
 (4, 'Luka', 'Horvat');

INSERT INTO ucilnice (id_ucilnica, id_sola, oznaka) VALUES
 (1, 1, 'K9'), (2, 1, 'A11'), (3, 1, 'TELOVADNICA'), (4, 2, 'L1');

INSERT INTO ure (id_razred, id_predmet, id_ucitelj, id_ucilnica, dan, zap_ura) VALUES
 (1, 1, 1, 1, 1, 1), (1, 2, 2, 1, 1, 2), (1, 4, 4, 2, 1, 3),
 (1, 3, 3, 1, 2, 1), (1, 1, 1, 1, 2, 2), (1, 5, NULL, 3, 2, 3),
 (1, 4, 4, 2, 3, 1), (1, 4, 4, 2, 3, 2),
 (2, 2, 2, 2, 1, 1), (2, 1, 1, 2, 1, 2);