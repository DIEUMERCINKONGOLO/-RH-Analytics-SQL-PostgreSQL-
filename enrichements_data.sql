-- on va crée la colonne anciennté à la table employées(année)

ALTER TABLE employes ADD  COLUMN anciennte INT;

UPDATE employes 
SET anciennte=
EXTRACT(YEAR FROM AGE(COALESCE(date_depart,CURRENT_DATE),date_embauche))

SELECT anciennte FROM employes;


--cohorte d'embauche 
ALTER TABLE employes ADD COLUMN cohorte_embauche INT;

UPDATE employes
SET cohorte_embauche=
EXTRACT(YEAR FROM date_embauche);
SELECT cohorte_embauche FROM employes;

--score moyen par employé
CREATE VIEW performance_moyenne AS
SELECT id_employe,ROUND(AVG(score),2) AS score_moyen FROM performance
GROUP BY id_employe;
-- création catégorie de performance
CREATE VIEW performance_categorie AS
SELECT p.id_employe, p.score_moyen,
CASE 
WHEN p.score_moyen > 60 THEN 'faible' 

WHEN p.score_moyen BETWEEN 60 AND 80 THEN 'moyenne'
ELSE 'Elevée'
END AS categorie_performance
FROM performance_moyenne p;
SELECT * FROM performance_categorie


SELECT e.nom , p.departements 