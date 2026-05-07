-- Question1 :combien des employés sont actifs? :120
SELECT COUNT(*) AS employes_actifs FROM employes
WHERE date_depart IS NULL 

--Question2 :combien de depart a vont nous eu au 12 derniers mois?:6
SELECT COUNT(*) AS depart_mois_12
FROM turnover 
WHERE date_depart>= CURRENT_DATE- INTERVAL '12 months';

--Question3 :quel départements ont le turnovor le plus de 5ans
SELECT d.nom_departement,
COUNT(t.id_depart) AS nombre_depart
FROM  turnover t
JOIN employes e
ON t.id_employe=e.id_employe
JOIN departements d
ON e.id_departement=d.id_departement
GROUP BY d.nom_departement
ORDER BY nombre_depart DESC


--Question4 : Quel est le salaire moyen par departement 

SELECT d.nom_departement,ROUND(AVG(e.Salaire),2) AS salaire_moyen
FROM employes e
JOIN departements d 
ON e.id_departement=d.id_departement
GROUP BY d.nom_departement


--Question5 : Quel employés à plus de 5 ans anciennete 
SELECT id_employe,nom, prenom,anciennte FROM employes
WHERE anciennte>5
ORDER BY anciennte DESC
;
--Question6 : classez les départements par performance moyen

SELECT d.nom_departement ,ROUND(AVG(p.score),2)AS departement_moyenne
FROM performance p
JOIN  employes e
ON p.id_employe=e.id_employe
JOIN departements d
ON e.id_departement=d.id_departement
GROUP BY d.nom_departement


--Question7 des données les 10 meilleurs employées sur les trois trimestrielle
SELECT
 e.nom ,
e.prenom,
e.id_employe ,
ROUND(AVG(p.score),2)score_moyen,
COUNT(*) AS nb_trimeste
FROM performance p
JOIN employes e
ON p.id_employe=e.id_employe
GROUP BY e.id_employe,e.nom, e.prenom
HAVING COUNT(*)>=3
ORDER BY score_moyen DESC
LIMIT 10;

--Question8 identifier les emplyées les moins performant et leur département
 SELECT 
 e.nom ,
e.prenom,
d.nom_departement, ROUND(AVG(p.score),2)score_moyen FROM performance p
JOIN employes e
ON p.id_employe=e.id_employe
JOIN departements d
ON e.id_departement=d.id_departement
GROUP BY e.nom,e.prenom,d.nom_departement
HAVING AVG(p.score)<60
ORDER BY AVG(p.score) ASC;

--Question9 calculer la retention moyenne par coherte embauche

SELECT
    cohorte_embauche,
    ROUND(AVG( anciennte),2)anciennete_moyen FROM employes
GROUP BY cohorte_embauche
ORDER BY cohorte_embauche DESC;


SELECT nom,date_embauche,date_depart, anciennte,cohorte_embauche FROM employes


--Question10 : quel département recrute de plus 
SELECT d.nom_departement,COUNT(e.id_employe) AS nombre_recrutement
FROM employes e
JOIN departements d
ON e.id_departement=d.id_departement
GROUP BY d.nom_departement
ORDER BY COUNT(e.id_employe) DESC
;


--propotion de depart volontaire
SELECT type_depart ,COUNT(*)AS nombre_depart,
 ROUND(COUNT(*)*100.0/SUM(COUNT(*)) OVER(),2)AS pourcentage
 FROM turnover
 GROUP BY type_depart
;

SELECT e.nom ,e.prenom ,t.type_depart FROM turnover t
JOIN employes e
ON t.id_employe=e.id_employe
WHERE t.type_depart='Démission'


SELECT * FROM turnover

--Question12 : faire la distribution des postes par anciennte
SELECT nom, poste,
CASE
WHEN anciennte <2 THEN '0 à 2 ans'
WHEN anciennte BETWEEN 2 AND 5 THEN '2 à 5 ans'
ELSE '5 ans plys' END AS tranche_anciennte
FROM employes
GROUP BY nom, poste, tranche_anciennte
ORDER BY  tranche_anciennte ASC

--Question 13 ;quel employé n'ont pas reçu le feedbak cette année
SELECT e.id_employe, e.nom ,e.prenom FROM employes e
 LEFT JOIN performance p
 ON e.id_employe=p.id_employe
 AND EXTRACT (YEAR FROM p.date_evaluation )= EXTRACT(YEAR FROM CURRENT_DATE)
 WHERE p.id_employe IS NULL AND
  e.date_depart IS NULL;

  --segmentation des employées par niveau de performance
  SELECT categorie_performance,COUNT(*)nombre_employé
   FROM performance_categorie
  GROUP BY categorie_performance;


  --tableau KPI par département et par cohorte

  SELECT d.nom_departement,e.cohorte_embauche,
  COUNT(e.id_employe)effectif,
  AVG(e.salaire)salaire_moyen,
  AVG(p.score_moyen)score_moyen,
  AVG(e.anciennte)anciennete_moyen
  FROM employes e
  JOIN departements d
  ON e.id_departement=d.id_departement
  LEFT JOIN performance_moyenne p
  ON e.id_employe=p.id_employe
  GROUP BY d.nom_departement,e.cohorte_embauche


