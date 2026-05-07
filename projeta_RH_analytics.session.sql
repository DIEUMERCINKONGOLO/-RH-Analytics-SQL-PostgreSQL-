--creation de table département
CREATE TABLE departements(
id_departement INT PRIMARY KEY,
nom_departement VARCHAR(100),
manager VARCHAR(100),
budget NUMERIC

);


--creation de table employes
CREATE TABLE employes(
id_employe INT PRIMARY KEY,
nom VARCHAR(100),
prenom VARCHAR(100),
id_departement INT,
date_embauche DATE,
date_depart DATE,
poste VARCHAR(50),
salaire NUMERIC,
FOREIGN KEY(id_departement)REFERENCES departements(id_departement)

);
--creation de table performance
CREATE TABLE performance(

id_performances INT PRIMARY KEY   ,
id_employe INT,
date_evaluation DATE,
score INT,
oblectifs_attients BOOLEAN,
FOREIGN key (id_employe)REFERENCES employes(id_employe)
)
;
SELECT * FROM performance
--creation de table turnover
CREATE TABLE turnover(

    id_depart INT PRIMARY KEY,
    id_employe INT,
    date_depart DATE,
    type_depart VARCHAR(50),
    anciente INT
)
;

SELECT * FROM departements;

SELECT * FROM employes;

SELECT * FROM performance;

SELECT * FROM turnover;

