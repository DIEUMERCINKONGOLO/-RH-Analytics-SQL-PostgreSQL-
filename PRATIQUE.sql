--1Afficher tous les employés.
SELECT * FROM employes;


--2Afficher nom, prénom et salaire de tous les employés.
SELECT nom, prenom,salaire FROM employes;


--3Afficher les employés avec salaire supérieur à 80 000.
SELECT * FROM employes 
WHERE salaire> 80000;


--4Afficher les employés du département IT.
SELECT *FROM employes e
JOIN departements d
ON e.id_departement=d.id_departement
WHERE d.nom_departement='IT';


--5Compter le nombre total d'employés.
SELECT COUNT(*) AS nombre_employé FROM employes;


--6Afficher les différents postes dans l’entreprise.
SELECT DISTINCT poste FROM employes;


--7Afficher les employés embauchés après 2020.X
SELECT *, EXTRACT(YEAR FROM date_embauche)  FROM employes
WHERE date_embauche >'2022' 

 SELECT date_embauche FROM employes


 --8Afficher les 10 salaires les plus élevés.
 SELECT  * FROM employes
 ORDER BY salaire DESC
 LIMIT 10;



 --9Afficher les employés qui ont quitté l’entreprise.
 SELECT nom,prenom,date_embauche FROM employes
 WHERE date_depart IS NOT NULL;

 --10Afficher le salaire moyen de l’entreprise.
 SELECT d.nom_departement, ROUND(AVG(e.salaire),2)AS salaire_moyen FROM employes e
 JOIN departements d
 ON e.id_departement=d.id_departement
 GROUP BY d.nom_departement


 --11Calculer le salaire moyen par département.
SELECT d.nom_departement,AVG(e.salaire)AS salaire_moyen FROM employes e 
JOIN departements d
ON e.id_departement=d.id_departement
GROUP BY d.nom_departement


--12Afficher le nombre d'employés par département.
SELECT d.nom_departement, COUNT(e.id_employe) AS nom_eployée FROM employes e
JOIN departements d 
ON e.id_departement=d.id_departement
GROUP BY d.nom_departement
ORDER BY nom_eployée DESC


--  13Afficher les départements ayant plus de 10 employés.
SELECT d.nom_departement, COUNT(e.id_employe) AS nom_eployée FROM employes e 
JOIN departements d  
ON e.id_departement=d.id_departement
GROUP BY d.nom_departement
HAVING COUNT(e.id_employe)>10
ORDER BY COUNT(e.id_employe) DESC ;


--14Afficher le salaire maximum par département.
SELECT d.nom_departement,MAX(e.salaire)AS salaire_max FROM employes e 
JOIN departements d
ON e.id_departement=d.id_departement
GROUP BY d.nom_departement
ORDER BY MAX(e.salaire) DESC ;

--15Afficher les employés avec score de performance supérieur à 90.
SELECT e.nom,e.prenom , p.score FROM performance p
JOIN employes e
ON p.id_employe=e.id_employe
WHERE p.score>90;

--17Afficher la moyenne des scores de performance par employé.
SELECT e.nom ,e.prenom , ROUND(AVG(p.score),2)AS score_moyen FROM performance p
JOIN employes e 
ON
p.id_employe=e.id_employe
GROUP BY  e.nom ,e.prenom 


--18Afficher les employés qui ont atteint leurs objectifs
SELECT  e.nom ,e.prenom ,p.oblectifs_attients FROM performance p
JOIN employes e 
ON
p.id_employe=e.id_employe
WHERE p.oblectifs_attients = TRUE;


--19 afficher tout les nombres des employées qu'ont atteint leur objectifs
SELECT COUNT(e.id_employe) FROM performance p
JOIN employes e 
ON
p.id_employe=e.id_employe
WHERE p.oblectifs_attients = TRUE;

--20Afficher les employés qui n'ont jamais atteint leurs objectifs.
SELECT  e.nom ,e.prenom ,p.oblectifs_attients FROM performance p
JOIN employes e 
ON p.id_employe=e.id_employe
WHERE p.oblectifs_attients = FALSE;



--21Afficher les employés qui ont plus d'une évaluation de performance
SELECT GROUP BY e.nom ,e.prenom,



--22Afficher le nombre de départs par type_depart.
SELECT type_depart, COUNT(*)AS nombre_depart FROM turnover
GROUP BY type_depart
ORDER BY nombre_depart DESC


--23Afficher les 5 départements avec le salaire moyen le plus élevé.
SELECT d.nom_departement ,ROUND(AVG(e.salaire),2)AS salaire_moyen FROM employes e
JOIN departements d
ON e.id_departement=d.id_departement
GROUP BY d.nom_departement 
ORDER BY AVG(e.salaire) DESC
LIMIT 3



--24Afficher les employés ayant le score de performance le plus élevé.
SELECT e.nom ,e.prenom, MAX(score)score_élevé
FROM performance p
JOIN employes e 
ON p.id_employe=e.id_employe
GROUP BY  e.nom ,e.prenom
ORDER BY score_élevé DESC
LIMIT 10;


--25Trouver les employés qui gagnent plus que la moyenne de leur département.
 SELECT nom ,prenom,salaire FROM employes 
 WHERE  Salaire>(SELECT AVG(salaire) AS salaire_moyen FROM employes 
                
 
 
 );



--26Afficher le taux de turnover global de l’entreprise.





--27Afficher le nombre d'employés qui ont quitté l'entreprise par département.
 SELECT d.nom_departement, COUNT(e.id_employe)AS nombre_employé FROM employes e
 JOIN departements d
ON e.id_departement=d.id_departement
 WHERE date_depart IS NOT NULL
GROUP BY d.nom_departement 
ORDER BY nombre_employé DESC

--28Afficher l'ancienneté moyenne des employés qui ont quitté l’entreprise.
SELECT nom, prenom, ROUND(AVG(anciennte),2) AS ancienneté_moyenne FROM employes
WHERE date_depart IS NOT NULL
GROUP BY nom, prenom;


--29Trouver les employés ayant la meilleure performance dans chaque département.


--30Afficher les 3 employés les mieux payés dans chaque département.



--31Trouver le département avec le plus grand taux de turnover.


--32Afficher les employés dont la performance s’améliore au fil du temps
________________________________________
