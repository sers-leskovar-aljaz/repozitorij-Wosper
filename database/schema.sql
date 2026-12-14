-- eUrnik: struktura baze
-- Uvozi v phpMyAdmin v ŽE IZBRANO bazo (zavihek Uvoz). Skripta je ponovljiva:
-- najprej pobriše stare tabele, nato jih ustvari znova.

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS ure;
DROP TABLE IF EXISTS ucilnice;
DROP TABLE IF EXISTS ucitelji;
DROP TABLE IF EXISTS predmeti;
DROP TABLE IF EXISTS razredi;
DROP TABLE IF EXISTS sole;
SET FOREIGN_KEY_CHECKS = 1;

CREATE TABLE sole (
    id_sola   INT UNSIGNED NOT NULL AUTO_INCREMENT,
    naziv     VARCHAR(120) NOT NULL,
    kraj      VARCHAR(60)  NOT NULL,
    PRIMARY KEY (id_sola),
    UNIQUE KEY uq_sole_naziv (naziv)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_slovenian_ci;

CREATE TABLE razredi (
    id_razred INT UNSIGNED NOT NULL AUTO_INCREMENT,
    id_sola   INT UNSIGNED NOT NULL,
    oznaka    VARCHAR(10)  NOT NULL,          -- npr. 3.A
    PRIMARY KEY (id_razred),
    UNIQUE KEY uq_razred_na_soli (id_sola, oznaka),
    CONSTRAINT fk_razredi_sola FOREIGN KEY (id_sola)
        REFERENCES sole (id_sola) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_slovenian_ci;

CREATE TABLE predmeti (
    id_predmet INT UNSIGNED NOT NULL AUTO_INCREMENT,
    kratica    VARCHAR(10) NOT NULL,          -- npr. MAT
    naziv      VARCHAR(80) NOT NULL,
    PRIMARY KEY (id_predmet),
    UNIQUE KEY uq_predmeti_kratica (kratica)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_slovenian_ci;

CREATE TABLE ucitelji (
    id_ucitelj INT UNSIGNED NOT NULL AUTO_INCREMENT,
    ime        VARCHAR(50) NOT NULL,
    priimek    VARCHAR(50) NOT NULL,
    PRIMARY KEY (id_ucitelj)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_slovenian_ci;

CREATE TABLE ucilnice (
    id_ucilnica INT UNSIGNED NOT NULL AUTO_INCREMENT,
    id_sola     INT UNSIGNED NOT NULL,
    oznaka      VARCHAR(20)  NOT NULL,        -- npr. R12
    PRIMARY KEY (id_ucilnica),
    UNIQUE KEY uq_ucilnica_na_soli (id_sola, oznaka),
    CONSTRAINT fk_ucilnice_sola FOREIGN KEY (id_sola)
        REFERENCES sole (id_sola) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_slovenian_ci;

-- Ena vrstica = ena šolska ura v tedenskem urniku razreda.
CREATE TABLE ure (
    id_ura      INT UNSIGNED NOT NULL AUTO_INCREMENT,
    id_razred   INT UNSIGNED NOT NULL,
    id_predmet  INT UNSIGNED NOT NULL,
    id_ucitelj  INT UNSIGNED NULL,
    id_ucilnica INT UNSIGNED NULL,
    dan         TINYINT UNSIGNED NOT NULL,    -- 1 = ponedeljek ... 5 = petek
    zap_ura     TINYINT UNSIGNED NOT NULL,    -- 1. ura ... 10. ura
    PRIMARY KEY (id_ura),
    UNIQUE KEY uq_razred_termin (id_razred, dan, zap_ura),
    CONSTRAINT chk_ure_dan CHECK (dan BETWEEN 1 AND 5),
    CONSTRAINT chk_ure_zap CHECK (zap_ura BETWEEN 1 AND 10),
    CONSTRAINT fk_ure_razred FOREIGN KEY (id_razred)
        REFERENCES razredi (id_razred) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_ure_predmet FOREIGN KEY (id_predmet)
        REFERENCES predmeti (id_predmet) ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_ure_ucitelj FOREIGN KEY (id_ucitelj)
        REFERENCES ucitelji (id_ucitelj) ON DELETE SET NULL ON UPDATE CASCADE,
    CONSTRAINT fk_ure_ucilnica FOREIGN KEY (id_ucilnica)
        REFERENCES ucilnice (id_ucilnica) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_slovenian_ci;