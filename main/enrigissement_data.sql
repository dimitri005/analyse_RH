--enciennete des employes

ALTER TABLE employe
ADD COLUMN anciennete INT;

UPDATE employe
SET anciennete = EXTRACT(YEAR FROM AGE(NOW(), date_embauche)); -- Calcul de l'ancienneté en années à partir de la date d'embauche


--cree des cohorte d'embauche

ALTER TABLE employe
ADD COLUMN cohortes_embauche VARCHAR(255);

UPDATE employe
SET cohortes_embauche = EXTRACT (YEAR FROM date_embauche)  -- 

-- trouver le score moyen par employer 

CREATE VIEW score_moyen AS
SELECT
    id_employe,
    ROUND(AVG(score), 2) AS score_moyen
FROM performance
GROUP BY id_employe;

--categorie de performance 
CREATE VIEW performance_categorie AS
SELECT  
      p.id_employe,
      p.score_moyen, 
      CASE  -- 
            WHEN p.score_moyen < 60 THEN 'FAIBLE'
            WHEN p.score_moyen BETWEEN 60 AND 80 THEN 'MOYEN'
            ELSE 'ELEVE'  
            END AS categorie_performance 
FROM score_moyen p;

-- afficher


