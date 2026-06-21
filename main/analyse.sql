--compter le nombre d'employer actif presentement 

SELECT COUNT (*) AS employer_actif
FROM employe
WHERE date_depart IS NULL

-- combien de depart avont nous eu sur les 12 dernier mois 

SELECT COUNT (*) AS depart_ressent
from turnover
where date_depart  >= NOW() - INTERVAL '12 months'


-- quel departement on le turnover le plus elevé



-- salaire moyen par depardement 

SELECT 
    d.nom_departement, 
    ROUND(AVG(e.salaire), 2) AS salaire_moyen 
FROM employe e
JOIN departement d ON e.departement_id = d.id_departement
GROUP BY d.nom_departement
ORDER BY salaire_moyen DESC;


--employer qui on plus de 5 ans d'enciennete

SELECT id_employe,
    nom,
    prenom,
    anciennete AS employer_5ans 
FROM employe 
WHERE anciennete > 5
ORDER BY anciennete DESC;

-- classer les departement par moyenne trimestrielle 

SELECT 
    d.nom_departement, 
    ROUND(AVG(p.score), 2) AS salaire_moyen
    
FROM performance p
JOIN employe e ON p.id_employe = e.id_employe
JOIN departement d ON e.departement_id = d.id_departement
GROUP BY d.nom_departement
ORDER BY salaire_moyen DESC;



-- Identifier les 10 meilleurs employés
SELECT e.id_employe AS id_employe,
       e.nom AS nom_employe,
       e.prenom AS prenom_employe
FROM performance p
JOIN employe e ON p.id_employe = e.id_employe
GROUP BY e.id_employe
ORDER BY AVG(p.score)  DESC  
LIMIT 10;


-- Identifier les 10 meilleurs employés sur 3 trimestres
SELECT p.id_employe,  
    e.nom AS nom_employe,
    e.prenom AS prenom_employe,
    AVG(p.score) AS score_moyen,
    COUNT(*) AS nombre_trimestre
FROM performance p
JOIN employe e ON p.id_employe = e.id_employe
GROUP BY p.id_employe, e.nom, e.prenom
HAVING COUNT(*) >= 3
ORDER BY score_moyen DESC
LIMIT 10;

    
-- identifier les employer les moin performant et leurs departement

SELECT 
    e.id_employe,
    e.nom          AS nom_employe,
    e.prenom       AS prenom_employe,
    d.nom_departement,
    ROUND(AVG(p.score), 2) AS score_moyen
FROM performance p
JOIN employe e   ON p.id_employe  = e.id_employe
JOIN departement d ON e.departement_id = d.id_departement
GROUP BY e.id_employe, e.nom, e.prenom, d.nom_departement
HAVING AVG(p.score) < 60
ORDER BY score_moyen ASC;


-- calculer la retention moyen par cohorte d'embauche

select 
        cohortes_embauche,
        Round (AVG (anciennete) ,2) AS anciennete_moyen
        from employe
        group BY cohortes_embauche
        order BY cohortes_embauche ; 


-- quel departement recrute le plus   

SELECT
    d.nom_departement,
    count(e.id_employe) as recrutement
    from employe e
    join departement d on e.departement_id = d.id_departement
    GROUP BY d.nom_departement
    order BY recrutement desc ;


-- proportion de depart : volontaire vs involontaire

SELECT
    type_depart,
    COUNT(*) AS nombre_departs,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 2) AS pourcentage
FROM turnover
GROUP BY type_depart;

-- disbution des postes par enciennete 

SELECT
    poste,
    CASE
        WHEN anciennete < 2        THEN '0-2 ans'
        WHEN anciennete BETWEEN 2 AND 5 THEN '2-5 ans'
        ELSE '5+ ans'
    END AS tranche_anciennete,
    COUNT(*) AS nombre_employes
FROM employe
GROUP BY poste, tranche_anciennete
ORDER BY poste, tranche_anciennete;

-- quel employer n'on pas recu de feedback cet annee

select 

e.id_employe,
e.nom,
e.prenom
from employe e
left join performance p
on e.id_employe = p.id_employe
and extract (year from p.date_evaluation)=extract(year from current_date)
where p.id_employe is null
and e.date_depart is null


-- segmentation des employer par niveau de performance

select 
         categorie_performance,
         count(*) as nombre_employe
         from performance_categorie
         group BY categorie_performance 
         order BY nombre_employe desc ;


-- tableau kpi par cohorte et par departement

SELECT 
    d.nom_departement,
    e.cohortes_embauche,                          -- ✅ existe maintenant (attention au "s")
    COUNT(e.id_employe) AS effectif,
    ROUND(AVG(e.salaire), 2) AS salaire_moyen,
    ROUND(AVG(pm.score_moyen), 2) AS score_moyen,  -- on utilise la vue !
    ROUND(AVG(e.anciennete), 2) AS anciennete_moyen
FROM employe e
JOIN departement d ON e.departement_id = d.id_departement
LEFT JOIN score_moyen pm ON pm.id_employe = e.id_employe  -- ✅ utilise la VIEW créée
GROUP BY d.nom_departement, e.cohortes_embauche
ORDER BY d.nom_departement, e.cohortes_embauche;



