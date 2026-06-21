-- creation de la table departement
CREATE TABLE departement (
    id_departement SERIAL PRIMARY KEY,
    nom_departement VARCHAR(255) NOT NULL,
    manager_id INT,
    budget DECIMAL(15,2) NOT NULL
);

-- creation de la table employe
CREATE TABLE employe (
    id_employe SERIAL PRIMARY KEY,
    nom VARCHAR(255) NOT NULL,
    prenom VARCHAR(255) NOT NULL,
    poste VARCHAR(255) NOT NULL,
    departement_id INT,
    salaire DECIMAL(15, 2) NOT NULL,
    date_embauche DATE NOT NULL,
    date_depart DATE,
    FOREIGN KEY (departement_id) REFERENCES departement(id_departement)
);



-- creation de la table performance
CREATE TABLE performance (
    id_performance SERIAL PRIMARY KEY,
    id_employe INT,
    date_evaluation DATE NOT NULL,
    score INT NOT NULL,
    objectifs_atteints BOOLEAN NOT NULL,
    FOREIGN KEY (id_employe) REFERENCES employe(id_employe)
);




--creation de la table turnover

CREATE TABLE turnover (
    id_depart INT PRIMARY KEY,
    id_employe INT,
    date_depart DATE NOT NULL,
    type_depart VARCHAR(255) NOT NULL,
    anciennete INT NOT NULL,
    FOREIGN KEY (id_employe) REFERENCES employe(id_employe)
);


SELECT * FROM departement;
SELECT * FROM employe;
SELECT * FROM performance;
SELECT * FROM turnover;


