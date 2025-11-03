SET NAMES utf8mb4;
SET sql_notes = 0;
DROP DATABASE IF EXISTS tifosi;
SET sql_notes = 1;

CREATE DATABASE tifosi
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;
USE tifosi;


-- Utilisateur applicatif

DROP USER IF EXISTS 'tifosi'@'localhost';
CREATE USER 'tifosi'@'localhost' IDENTIFIED BY 'T!f0si_Str33tF00d#25';
GRANT ALL PRIVILEGES ON tifosi.* TO 'tifosi'@'localhost';
FLUSH PRIVILEGES;


-- Tables de référence


CREATE TABLE marque (
  id_marque INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  nom       VARCHAR(50) NOT NULL,
  CONSTRAINT uq_marque_nom UNIQUE (nom)
) ENGINE = InnoDB;

CREATE TABLE ingredient (
  id_ingredient INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  nom           VARCHAR(50) NOT NULL,
  CONSTRAINT uq_ingredient_nom UNIQUE (nom)
) ENGINE = InnoDB;

-- Noyau métier


CREATE TABLE focaccia (
  id_focaccia INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  nom         VARCHAR(50) NOT NULL,
  prix        DECIMAL(8,2) NOT NULL,
  CONSTRAINT ck_focaccia_prix CHECK (prix >= 0),
  CONSTRAINT uq_focaccia_nom  UNIQUE (nom)
) ENGINE = InnoDB;

CREATE TABLE boisson (
  id_boisson INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  nom        VARCHAR(50) NOT NULL,
  id_marque  INT UNSIGNED NOT NULL,
  CONSTRAINT fk_boisson_marque
    FOREIGN KEY (id_marque)
    REFERENCES marque (id_marque)
    ON UPDATE CASCADE
    ON DELETE RESTRICT,
  CONSTRAINT uq_boisson_nom_marque UNIQUE (nom, id_marque)
) ENGINE = InnoDB;

CREATE TABLE menu (
  id_menu INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  nom     VARCHAR(50) NOT NULL,
  prix    DECIMAL(8,2) NOT NULL,
  CONSTRAINT ck_menu_prix CHECK (prix >= 0),
  CONSTRAINT uq_menu_nom  UNIQUE (nom)
) ENGINE = InnoDB;

CREATE TABLE client (
  id_client   INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  nom         VARCHAR(100) NOT NULL,
  email       VARCHAR(100) NOT NULL,
  code_postal INT UNSIGNED NOT NULL,
  CONSTRAINT uq_client_email UNIQUE (email)
) ENGINE = InnoDB;

-- Associations


-- focaccia comprend ingredient (quantité)
CREATE TABLE focaccia_ingredient (
  id_focaccia   INT UNSIGNED NOT NULL,
  id_ingredient INT UNSIGNED NOT NULL,
  quantite      INT UNSIGNED NOT NULL,
  CONSTRAINT ck_quantite_pos CHECK (quantite > 0),
  PRIMARY KEY (id_focaccia, id_ingredient),
  CONSTRAINT fk_fi_focaccia
    FOREIGN KEY (id_focaccia)
    REFERENCES focaccia (id_focaccia)
    ON UPDATE CASCADE
    ON DELETE CASCADE,
  CONSTRAINT fk_fi_ingredient
    FOREIGN KEY (id_ingredient)
    REFERENCES ingredient (id_ingredient)
    ON UPDATE CASCADE
    ON DELETE RESTRICT
) ENGINE = InnoDB;

-- menu est constituée de focaccia
CREATE TABLE menu_focaccia (
  id_menu     INT UNSIGNED NOT NULL,
  id_focaccia INT UNSIGNED NOT NULL,
  PRIMARY KEY (id_menu, id_focaccia),
  CONSTRAINT fk_mf_menu
    FOREIGN KEY (id_menu)
    REFERENCES menu (id_menu)
    ON UPDATE CASCADE
    ON DELETE CASCADE,
  CONSTRAINT fk_mf_focaccia
    FOREIGN KEY (id_focaccia)
    REFERENCES focaccia (id_focaccia)
    ON UPDATE CASCADE
    ON DELETE RESTRICT
) ENGINE = InnoDB;

-- menu contient boisson
CREATE TABLE menu_boisson (
  id_menu    INT UNSIGNED NOT NULL,
  id_boisson INT UNSIGNED NOT NULL,
  PRIMARY KEY (id_menu, id_boisson),
  CONSTRAINT fk_mb_menu
    FOREIGN KEY (id_menu)
    REFERENCES menu (id_menu)
    ON UPDATE CASCADE
    ON DELETE CASCADE,
  CONSTRAINT fk_mb_boisson
    FOREIGN KEY (id_boisson)
    REFERENCES boisson (id_boisson)
    ON UPDATE CASCADE
    ON DELETE RESTRICT
) ENGINE = InnoDB;

-- client achète menu (avec date)
CREATE TABLE achat (
  id_achat   BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  id_client  INT UNSIGNED NOT NULL,
  id_menu    INT UNSIGNED NOT NULL,
  date_achat DATE NOT NULL,
  CONSTRAINT fk_achat_client
    FOREIGN KEY (id_client)
    REFERENCES client (id_client)
    ON UPDATE CASCADE
    ON DELETE RESTRICT,
  CONSTRAINT fk_achat_menu
    FOREIGN KEY (id_menu)
    REFERENCES menu (id_menu)
    ON UPDATE CASCADE
    ON DELETE RESTRICT,
  INDEX ix_achat_date (date_achat),
  UNIQUE KEY uq_achat_unique (id_client, id_menu, date_achat)
) ENGINE = InnoDB;


-- Index de confort


CREATE INDEX ix_boisson_marque   ON boisson (id_marque);
CREATE INDEX ix_fi_ingredient    ON focaccia_ingredient (id_ingredient);
CREATE INDEX ix_mf_focaccia      ON menu_focaccia (id_focaccia);
CREATE INDEX ix_mb_boisson       ON menu_boisson (id_boisson);
