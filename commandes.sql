/*DROP TABLE IF EXISTS Eleve;
DROP TABLE IF EXISTS Joueur;
DROP TABLE IF EXISTS Agent;
DROP TABLE IF EXISTS Matiere;
DROP TABLE IF EXISTS Vendeur;
DROP TABLE IF EXISTS Clients;
DROP TABLE IF EXISTS Commande;*/
DROP TABLE IF EXISTS Proprietaire CASCADE;
DROP TABLE IF EXISTS Animal CASCADE;


/*CREATE TABLE Eleve(
nom VARCHAR(255) PRIMARY KEY,
prenom VARCHAR(255) NOT NULL,
naissance DATE,
adresse VARCHAR(255),
cp CHAR(5),
age INT,
email VARCHAR(20),
CHECK(age >= 18),
CHECK(email LIKE '%@%.__')
);


CREATE TABLE Joueur(
    nom VARCHAR(255),
    prenom VARCHAR(255),
    couleurMaillot VARCHAR(30),
    salaire NUMERIC (9,2),
    tel VARCHAR(15)
);

CREATE TABLE Agent(
    AgentID INT PRIMARY KEY   
);

CREATE TABLE Eleve(
    eleveid INT PRIMARY KEY,
    nom VARCHAR(255) NOT NULL,
    prenom VARCHAR(255) NOT NULL,
    naissance DATE NOT NULL
);

CREATE TABLE Matiere(
    Matiereid INT PRIMARY KEY,
    Nom VARCHAR(255) NOT NULL,
    Eleveid INT,
    FOREIGN KEY(eleveid) REFERENCES Eleve
);

CREATE TABLE Vendeur(
    Vendeurid INT PRIMARY KEY,
    Nom VARCHAR(255) NOT NULL,
    Ville VARCHAR(255),
    Salaire NUMERIC(10,2)
);

CREATE TABLE Clients(
    Clientid INT PRIMARY KEY,
    Nom VARCHAR(255),
    Ville VARCHAR(255),
    Vendeurid INT,
    FOREIGN KEY(Vendeurid) REFERENCES Vendeur
);

CREATE TABLE Commande(
    Commandeid INT PRIMARY KEY,
    Prix NUMERIC (10,2),
    Vendeurid INT,
    Clientid INT,
    FOREIGN KEY(Clientid) REFERENCES Clients,
    FOREIGN KEY(Vendeurid) REFERENCES Vendeur
);*/

CREATE TABLE Proprietaire(
    proId INT PRIMARY KEY,
    nom VARCHAR(255),
    prenom VARCHAR(255)
);

CREATE TABLE Animal(
    aniid INT PRIMARY KEY,
    espece VARCHAR(255),
    sexe VARCHAR(1),
    naissance DATE,
    nom VARCHAR(255),
    commentaire TEXT,
    proid INT,
    FOREIGN KEY (proid) REFERENCES Proprietaire
);

INSERT INTO Proprietaire
VALUES
(1, 'NICOLAS', 'Patrice'),
(2,'DUHEM','Aude');

INSERT INTO Animal
VALUES (1, 'Chien', 'M', '2015-02-01','Linux', 'gentil', 1),
(2, 'Chat',NULL, '2020-11-01','Pile-Poil' , NULL, 1),
(3, 'Chien', 'F', '2017-04-01', 'Nova', 'Peureuse', 2),
(4, 'Lapin', 'M', '2020-07-01', 'Jeannot', NULL, 2);

SELECT * FROM Animal;

SELECT espece,nom FROM animal WHERE commentaire IS NULL;

SELECT nom
FROM Animal
WHERE nom