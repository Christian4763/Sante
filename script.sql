CREATE DATABASE Sante;
USE Sante;

CREATE TABLE t_patient(  
    id int NOT NULL PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(255) NOT NULL,
    prenom VARCHAR(255) NOT NULL,
    genre CHAR(1) NOT NULL,
    date_naissance DATE NOT NULL,
    lieu_naissance VARCHAR(255) NOT NULL,
    num_tel int,
    CIN int,
    adresse VARCHAR(255) NOT NULL
);