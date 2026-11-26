DROP TABLE ADMISSIONS CASCADE CONSTRAINTS;

DROP TABLE APPARTENIR CASCADE CONSTRAINTS;

DROP TABLE AVOIR CASCADE CONSTRAINTS;

DROP TABLE AVOIR_NOTE CASCADE CONSTRAINTS;

DROP TABLE AVOIR_ROLE CASCADE CONSTRAINTS;

DROP TABLE COURS CASCADE CONSTRAINTS;

DROP TABLE ENSEIGNER CASCADE CONSTRAINTS;

DROP TABLE ETRE_ABSENT CASCADE CONSTRAINTS;

DROP TABLE ETRE_INSCRIT CASCADE CONSTRAINTS;

DROP TABLE ETUDIANTS CASCADE CONSTRAINTS;

DROP TABLE NOTER CASCADE CONSTRAINTS;

DROP TABLE PRENDRE CASCADE CONSTRAINTS;

DROP TABLE RESIDER CASCADE CONSTRAINTS;

DROP TABLE ADRESSES CASCADE CONSTRAINTS;

DROP TABLE CODE_POSTAL CASCADE CONSTRAINTS;

DROP TABLE ENSEIGNANTS CASCADE CONSTRAINTS;

DROP TABLE EVALUATIONS CASCADE CONSTRAINTS;

DROP TABLE FORMATIONS CASCADE CONSTRAINTS;

DROP TABLE JOURS CASCADE CONSTRAINTS;

DROP TABLE LYCEES CASCADE CONSTRAINTS;

DROP TABLE MODULES CASCADE CONSTRAINTS;

DROP TABLE SEMESTRES CASCADE CONSTRAINTS;

DROP TABLE UNITES_ENSEIGNEMENT CASCADE CONSTRAINTS;

DROP TABLE UTILISATEURS CASCADE CONSTRAINTS;

DROP TABLE VILLES CASCADE CONSTRAINTS;

DROP TABLE BUREAUX CASCADE CONSTRAINTS;

DROP TABLE DEPARTEMENTS CASCADE CONSTRAINTS;

DROP TABLE GROUPES CASCADE CONSTRAINTS;

DROP TABLE INDICATIFS CASCADE CONSTRAINTS;

DROP TABLE MATIERES_LYCEE CASCADE CONSTRAINTS;

DROP TABLE PAYS CASCADE CONSTRAINTS;

DROP TABLE ROLES CASCADE CONSTRAINTS;

DROP TABLE SPECIALITES CASCADE CONSTRAINTS;

DROP TABLE TYPES_BACS CASCADE CONSTRAINTS;

DROP TABLE TYPE_ENSEIGNANT CASCADE CONSTRAINTS;

DROP TABLE EMAILS CASCADE CONSTRAINTS;

DROP TABLE POSSEDER_MAIL CASCADE CONSTRAINTS;

DROP TABLE PARTIE_JOURNEE CASCADE CONSTRAINTS;

CREATE TABLE TYPE_ENSEIGNANT (
    idType VARCHAR2(255),
    CONSTRAINT pk_tens PRIMARY KEY (idType)
);

CREATE TABLE PARTIE_JOURNEE (
    matinAprem VARCHAR(255),
    CONSTRAINT pk_pj PRIMARY KEY (matinaprem)
);

CREATE TABLE BUREAUX (
    idBureau VARCHAR2(255),
    numeroTelephone VARCHAR2(255),
    CONSTRAINT pk_brx PRIMARY KEY (idBureau)
);

CREATE TABLE ROLES (
    idRole VARCHAR2(255),
    CONSTRAINT pk_role PRIMARY KEY (idRole)
);

CREATE TABLE PAYS(
    nomPays VARCHAR2(255),
    CONSTRAINT pk_pays PRIMARY KEY (nomPays)
);

CREATE TABLE DEPARTEMENTS (
    nomDepartement VARCHAR2(255),
    CONSTRAINT pk_dept PRIMARY KEY (nomDepartement)
);

CREATE TABLE INDICATIFS (
    indicatifCode VARCHAR2(3),
    CONSTRAINT pk_idc PRIMARY KEY (indicatifCode)
);

CREATE TABLE TYPES_BACS (
    idTypeBac NUMBER,
    nomTypeBac VARCHAR2(255),
    CONSTRAINT pk_tbac PRIMARY KEY (idTypeBac)
);

CREATE TABLE SPECIALITES (
    idSpecialite VARCHAR2(255),
    nomSpecialite VARCHAR2(255),
    CONSTRAINT pk_spec PRIMARY KEY (idSpecialite)
);

CREATE TABLE MATIERES_LYCEE (
    idMatiereL VARCHAR2(255),
    nomMatiereL VARCHAR2(255),
    CONSTRAINT pk_matl PRIMARY KEY (idMatiereL)
);

CREATE TABLE GROUPES (
    idGroupe VARCHAR2(255),
    nomGroupe VARCHAR2(255),
    CONSTRAINT pk_grp PRIMARY KEY (idGroupe)
);

CREATE TABLE UNITES_ENSEIGNEMENT (
    idUE VARCHAR2(255),
    nomUE VARCHAR2(255),
    coefficientUE VARCHAR2(255),
    CONSTRAINT pk_ue PRIMARY KEY (idUE)
);

CREATE TABLE MODULES (
    codeModule VARCHAR2(255),
    nomModule VARCHAR2(255),
    heuresCM NUMBER,
    heuresTP NUMBER,
    coefficientModule VARCHAR2(255),
    heuresTD NUMBER,
    CONSTRAINT pk_mod PRIMARY KEY (codeModule)
);

CREATE TABLE FORMATIONS (
    idFormation VARCHAR2(255),
    nomFormation VARCHAR2(255),
    CONSTRAINT pk_form PRIMARY KEY (idFormation)
);

CREATE TABLE EVALUATIONS (
    idEvaluation VARCHAR2(255),
    coefficient DECIMAL(15,2),
    noteMaximale VARCHAR2(255),
    CONSTRAINT pk_eval PRIMARY KEY (idEvaluation)
);

CREATE TABLE JOURS (
    dateJour DATE,
    CONSTRAINT pk_jour PRIMARY KEY (dateJour)
);

CREATE TABLE SEMESTRES (
    idSemestre NUMBER,
    dateDebut DATE,
    dateFin DATE,
    numeroSemestre DECIMAL(5,0),
    CONSTRAINT pk_sem PRIMARY KEY (idSemestre),
    CONSTRAINT fk_sem_dated FOREIGN KEY (dateDebut) REFERENCES JOURS(dateJour),
    CONSTRAINT fk_sem_datef FOREIGN KEY (dateFin) REFERENCES JOURS(dateJour),
);

CREATE TABLE EMAILS (
    adresseMail VARCHAR2(255),
    CONSTRAINT pk_emails PRIMARY KEY (adresseMail)
);

CREATE TABLE UTILISATEURS (
    idUtilisateur VARCHAR2(255),
    nom VARCHAR2(255),
    prenom VARCHAR2(255),
    adresseMail VARCHAR2(255),
    idBureau VARCHAR2(255),
    CONSTRAINT pk_util PRIMARY KEY (idUtilisateur),
    CONSTRAINT fk_util_bureau FOREIGN KEY (idBureau) REFERENCES BUREAUX(idBureau),
    CONSTRAINT fk_util_mail FOREIGN KEY (adresseMail) REFERENCES EMAILS(adresseMail)
);

CREATE TABLE VILLES (
    idVille NUMBER,
    nomVille VARCHAR2(255),
    nomDepartement VARCHAR2(255),
    indicatifCode VARCHAR2(3),
    nomPays VARCHAR2(255),
    CONSTRAINT pk_ville PRIMARY KEY (idVille),
    CONSTRAINT fk_ville_dept FOREIGN KEY (nomDepartement) REFERENCES DEPARTEMENTS(nomDepartement),
    CONSTRAINT fk_ville_idc FOREIGN KEY (indicatifCode) REFERENCES INDICATIFS(indicatifCode),
    CONSTRAINT fk_ville_pays FOREIGN KEY (nomPays) REFERENCES PAYS(nomPays)
);

CREATE TABLE CODE_POSTAL (
    numCode VARCHAR2(255),
    CONSTRAINT pk_cp PRIMARY KEY (numCode)
);

CREATE TABLE ADRESSES(
    idAdresse NUMBER,
    nomAdresse VARCHAR2(255),
    idVille NUMBER,
    numCode VARCHAR2(255) NOT NULL,
    CONSTRAINT pk_ad PRIMARY KEY (idAdresse),
    CONSTRAINT fk_ad_cp FOREIGN KEY(numCode) REFERENCES CODE_POSTAL(numCode),
    CONSTRAINT fk_ad_ville FOREIGN KEY(idVille) REFERENCES VILLES(idVille)
);

CREATE TABLE LYCEES (
    codeLycee VARCHAR2(255),
    nomLycee VARCHAR2(255),
    idVille NUMBER,
    CONSTRAINT pk_lycee PRIMARY KEY (codeLycee),
    CONSTRAINT fk_lycee_ville FOREIGN KEY (idVille) REFERENCES VILLES(idVille)
);

CREATE TABLE ENSEIGNANTS (
    idUtilisateur VARCHAR2(255),
    typeEnseignant VARCHAR2(255),
    CONSTRAINT pk_ens PRIMARY KEY (idUtilisateur),
    CONSTRAINT fk_ens_idU FOREIGN KEY (idUtilisateur) REFERENCES UTILISATEURS(idUtilisateur),
    CONSTRAINT fk_ens_type FOREIGN KEY (typeEnseignant) REFERENCES TYPE_ENSEIGNANT(idType)
);

CREATE TABLE COURS (
    idCours VARCHAR2(255),
    idEnseignant VARCHAR2(255) NOT NULL,
    idSemestre VARCHAR2(255) NOT NULL,
    idIntervenant VARCHAR2(255),
    CONSTRAINT pk_cours PRIMARY KEY (idCours),
    CONSTRAINT fk_cours_ens  FOREIGN KEY (idEnseignant) REFERENCES ENSEIGNANTS(idUtilisateur),
    CONSTRAINT fk_cours_util  FOREIGN KEY (idIntervenant) REFERENCES UTILISATEURS(idUtilisateur),
    CONSTRAINT fk_cours_sem FOREIGN KEY (idSemestre) REFERENCES SEMESTRES(idSemestre)
);

CREATE TABLE ADMISSIONS (
    idAdmission VARCHAR2(255),
    anneeAdmission VARCHAR2(255),
    idTypeBac NUMBER,
    codeLycee VARCHAR2(255),
    CONSTRAINT pk_adm PRIMARY KEY (idAdmission),
    CONSTRAINT fk_adm_typebac FOREIGN KEY (idTypeBac)  REFERENCES TYPES_BACS(idTypeBac),
    CONSTRAINT fk_adm_lycee   FOREIGN KEY (codeLycee)  REFERENCES LYCEES(codeLycee)
);

CREATE TABLE ETUDIANTS (
    idEtudiant VARCHAR2(255),
    nom VARCHAR2(255),
    prenom VARCHAR2(255),
    civilite VARCHAR2(255),
    dateNaissance DATE,
    nationalite VARCHAR2(255),
    email VARCHAR2(255),
    emailPerso VARCHAR2(255),
    telephone VARCHAR2(255),
    telephoneMobile VARCHAR2(255),
    etreBoursier NUMBER(1),
    idAdmission VARCHAR2(255),
    idVille NUMBER,
    CONSTRAINT pk_etud PRIMARY KEY (idEtudiant),
    CONSTRAINT fk_etud_date FOREI   GN KEY (dateNaissance) REFERENCES JOURS(dateJour),
    CONSTRAINT fk_etud_adm   FOREIGN KEY (idAdmission) REFERENCES ADMISSIONS(idAdmission),
    CONSTRAINT fk_etud_ville FOREIGN KEY (idVille)    REFERENCES VILLES(idVille),
    CONSTRAINT fk_etud_em FOREIGN KEY (email) REFERENCES EMAILS(adresseMail),
    CONSTRAINT fk_etud_empr FOREIGN KEY (emailPerso) REFERENCES EMAILS(adresseMail)
);

CREATE TABLE ABSENCES (
    idAbsence NUMBER,
    idEtudiant VARCHAR2(255),
    idCours VARCHAR2(255),
    date_absence DATE,
    motif VARCHAR2(255),
    estAbsent NUMBER(1),
    estJustifiee NUMBER(1),
    matinAprem VARCHAR2(255),
    CONSTRAINT pk_e_abs       PRIMARY KEY (idAbsence),
    CONSTRAINT fk_e_abs_etu   FOREIGN KEY (idEtudiant) REFERENCES ETUDIANTS(idEtudiant),
    CONSTRAINT fk_e_abs_cours FOREIGN KEY (idCours) REFERENCES COURS(idCours),
    CONSTRAINT fk_e_abs_date  FOREIGN KEY (date_absence) REFERENCES JOURS(dateJour)
);

CREATE TABLE avoir_role (
    idUtilisateur VARCHAR2(255),
    idRole VARCHAR2(255),
    CONSTRAINT pk_avoir_role PRIMARY KEY (idUtilisateur, idRole),
    CONSTRAINT fk_ar_util    FOREIGN KEY (idUtilisateur) REFERENCES UTILISATEURS(idUtilisateur),
    CONSTRAINT fk_ar_role    FOREIGN KEY (idRole)        REFERENCES ROLES(idRole)
);

CREATE TABLE avoir (
    idAdmission VARCHAR2(255),
    idSpecialite VARCHAR2(255),
    CONSTRAINT pk_avoir      PRIMARY KEY (idAdmission, idSpecialite),
    CONSTRAINT fk_av_adm     FOREIGN KEY (idAdmission) REFERENCES ADMISSIONS(idAdmission),
    CONSTRAINT fk_av_spec    FOREIGN KEY (idSpecialite) REFERENCES SPECIALITES(idSpecialite)
);

CREATE TABLE avoir_note (
    idAdmission VARCHAR2(255),
    idMatiereL VARCHAR2(255),
    note VARCHAR2(255),
    CONSTRAINT pk_avoir_note PRIMARY KEY (idAdmission, idMatiereL),
    CONSTRAINT fk_an_adm     FOREIGN KEY (idAdmission) REFERENCES ADMISSIONS(idAdmission),
    CONSTRAINT fk_an_mat     FOREIGN KEY (idMatiereL)  REFERENCES MATIERES_LYCEE(idMatiereL)
);

CREATE TABLE appartenir (
    idEtudiant VARCHAR2(255),
    idGroupe VARCHAR2(255),
    CONSTRAINT pk_appartenir PRIMARY KEY (idEtudiant, idGroupe),
    CONSTRAINT fk_ap_etud    FOREIGN KEY (idEtudiant) REFERENCES ETUDIANTS(idEtudiant),
    CONSTRAINT fk_ap_groupe  FOREIGN KEY (idGroupe)   REFERENCES GROUPES(idGroupe)
);

CREATE TABLE enseigner (
    idUE VARCHAR2(255),
    codeModule VARCHAR2(255),
    idCours VARCHAR2(255),
    CONSTRAINT pk_ener PRIMARY KEY (idUE, codeModule, idCours),
    CONSTRAINT fk_ener_ue FOREIGN KEY (idUE) REFERENCES UNITES_ENSEIGNEMENT(idUE),
    CONSTRAINT fk_ener_mod FOREIGN KEY (codeModule) REFERENCES MODULES(codeModule),
    CONSTRAINT fk_ener_cours FOREIGN KEY (idCours) REFERENCES COURS(idCours)
);

CREATE TABLE prendre (
    idEtudiant VARCHAR2(255),
    idCours VARCHAR2(255),
    CONSTRAINT pk_prend       PRIMARY KEY (idEtudiant, idCours),
    CONSTRAINT fk_prend_etu   FOREIGN KEY (idEtudiant) REFERENCES ETUDIANTS(idEtudiant),
    CONSTRAINT fk_prend_cours FOREIGN KEY (idCours) REFERENCES COURS(idCours)
);

CREATE TABLE posseder_mail (
    idEtudiant VARCHAR2(255),
    adresseMail VARCHAR2(255),
    CONSTRAINT pk_p_mail PRIMARY KEY (idEtudiant, adresseMail),
    CONSTRAINT fk_pm_etu FOREIGN KEY (idEtudiant) REFERENCES ETUDIANTS(idEtudiant),
    CONSTRAINT fk_pm_mail FOREIGN KEY (adresseMail) REFERENCES EMAILS(adresseMail)
);

CREATE TABLE etre_inscrit (
    idEtudiant VARCHAR2(255),
    idSemestre VARCHAR2(255),
    idFormation VARCHAR2(255),
    etatInscription VARCHAR2(255),
    promotion VARCHAR2(255),
    CONSTRAINT pk_e_ins      PRIMARY KEY (idEtudiant, idSemestre, idFormation),
    CONSTRAINT fk_e_ins_etu  FOREIGN KEY (idEtudiant) REFERENCES ETUDIANTS(idEtudiant),
    CONSTRAINT fk_e_ins_sem  FOREIGN KEY (idSemestre) REFERENCES SEMESTRES(idSemestre),
    CONSTRAINT fk_e_ins_form FOREIGN KEY (idFormation) REFERENCES FORMATIONS(idFormation)
);

CREATE TABLE noter (
    idEtudiant VARCHAR2(255),
    idCours VARCHAR2(255),
    idEvaluation VARCHAR2(255),
    note DECIMAL(6,2),
    CONSTRAINT pk_note       PRIMARY KEY (idEtudiant, idCours, idEvaluation),
    CONSTRAINT fk_note_etu   FOREIGN KEY (idEtudiant) REFERENCES ETUDIANTS(idEtudiant),
    CONSTRAINT fk_note_cours FOREIGN KEY (idCours) REFERENCES COURS(idCours),
    CONSTRAINT fk_note_eval  FOREIGN KEY (idEvaluation) REFERENCES EVALUATIONS(idEvaluation)
);

CREATE TABLE resider(
    idEtudiant VARCHAR2(255),
    idAdresse NUMBER,
    libelleAdresse VARCHAR2(255),
    CONSTRAINT pk_res PRIMARY KEY(idEtudiant, idAdresse),
    CONSTRAINT fk_res_etu FOREIGN KEY(idEtudiant) REFERENCES ETUDIANTS(idEtudiant),
    CONSTRAINT fk_res_ad FOREIGN KEY(idAdresse) REFERENCES ADRESSES(idAdresse)
);

DROP SEQUENCE seq_adresses;
CREATE SEQUENCE seq_adresses START WITH 1 INCREMENT BY 1;
DROP SEQUENCE seq_villes;
CREATE SEQUENCE seq_villes START WITH 1 INCREMENT BY 1;
DROP SEQUENCE seq_absences;
CREATE SEQUENCE seq_absences START WITH 1 INCREMENT BY 1;

-- TYPE_ENSEIGNANT
INSERT INTO TYPE_ENSEIGNANT (idType) 
SELECT DISTINCT "typeenseignant"
FROM UTILISATEURS_TEMP
WHERE "typeenseignant" IS NOT NULL;

-- JOURS
INSERT INTO JOURS (dateJour)
SELECT t."jour"
FROM (
    SELECT DISTINCT TO_DATE("jourabsence", 'YYYY-MM-DD') AS "jour"
    FROM ABSENCES_TEMP
    WHERE "jourabsence" IS NOT NULL
    UNION
    SELECT DISTINCT TO_DATE("date_naissance", 'YYYY-MM-DD') AS "jour"
    FROM ETUDIANTS_TEMP
    WHERE "date_naissance" IS NOT NULL
    UNION
    SELECT DISTINCT TO_DATE("datedebutsemestre", 'YYYY-MM-DD') AS "jour"
    FROM INSCRIPTIONS_ETUDIANT_SEM_TEMP
    WHERE "datedebutsemestre" IS NOT NULL
    UNION
    SELECT DISTINCT TO_DATE("datefinsemestre", 'YYYY-MM-DD') AS "jour"
    FROM INSCRIPTIONS_ETUDIANT_SEM_TEMP
    WHERE "datefinsemestre" IS NOT NULL
) t;

-- BUREAUX
INSERT INTO BUREAUX (idBureau, numeroTelephone) 
SELECT DISTINCT "numbureau", "telephonebureau"
FROM UTILISATEURS_TEMP
WHERE "numbureau" IS NOT NULL;

-- ROLES
INSERT INTO ROLES (idRole) 
SELECT DISTINCT "role"
FROM UTILISATEURS_TEMP
WHERE "role" IS NOT NULL;

-- PAYS
INSERT INTO PAYS (nomPays) 
SELECT DISTINCT "paysdomicile" 
FROM ETUDIANTS_TEMP
WHERE "paysdomicile" IS NOT NULL;

-- TYPES_BACS
INSERT INTO TYPES_BACS (idTypeBac, nomTypeBac) 
SELECT ROWNUM, "bac" 
FROM (SELECT DISTINCT "bac" FROM "ETUDIANTS_TEMP" WHERE "bac" IS NOT NULL);

-- SPECIALITES
INSERT INTO SPECIALITES (idSpecialite, nomSpecialite) 
SELECT DISTINCT "specialite", "specialite" 
FROM ETUDIANTS_TEMP 
WHERE "specialite" IS NOT NULL;

-- GROUPES
INSERT INTO GROUPES (idGroupe, nomGroupe) 
SELECT DISTINCT "idgroupe", "nomgroupe" 
FROM GROUPES_TEMP
WHERE "idgroupe" IS NOT NULL;

-- SEMESTRES
INSERT INTO SEMESTRES (idSemestre, numeroSemestre, dateDebut, dateFin) 
SELECT DISTINCT 
    "idsemestre", 
    "numerosemestre", 
    TO_DATE("datedebutsemestre", 'YYYY-MM-DD'), 
    TO_DATE("datefinsemestre", 'YYYY-MM-DD')
FROM INSCRIPTIONS_ETUDIANT_SEM_TEMP
WHERE "idsemestre" IS NOT NULL;

-- SEMESTRES (cours sans élève inscrit)
INSERT INTO SEMESTRES (idSemestre, numeroSemestre)
SELECT DISTINCT "idsemestre", "numsemestre"
FROM COURS_ENSEIGNANTS_TEMP
WHERE "idsemestre" IS NOT NULL
AND "idsemestre" NOT IN (SELECT "IDSEMESTRE" FROM "SEMESTRES");

-- UNITES_ENSEIGNEMENT
INSERT INTO UNITES_ENSEIGNEMENT (idUE, nomUE, coefficientUE) 
SELECT DISTINCT "idue", "nomue", "coefficientfue" 
FROM COURS_ENSEIGNANTS_TEMP
WHERE "idue" IS NOT NULL;

-- MODULES
INSERT INTO MODULES (codeModule, nomModule, heuresCM, heuresTP, coefficientModule, heuresTD) 
SELECT DISTINCT "codemodule", MAX("nommodule"), MAX("heures_cm"), MAX("heures_tp"), MAX("coefficientmodule"), MAX("heures_td")
FROM COURS_ENSEIGNANTS_TEMP
WHERE "nommodule" IS NOT NULL
GROUP BY "codemodule";

-- FORMATIONS
INSERT INTO FORMATIONS (idFormation, nomFormation) 
SELECT DISTINCT "codetypeformation", "nomtypeformation" 
FROM INSCRIPTIONS_ETUDIANT_SEM_TEMP
WHERE "codetypeformation" IS NOT NULL;

-- EVALUATIONS 
INSERT INTO EVALUATIONS (idEvaluation, coefficient, noteMaximale)
SELECT DISTINCT "idevaluation", MAX("coefficient"), MAX("note_max")
FROM NOTES_TEMP
WHERE "idevaluation" IS NOT NULL
GROUP BY "idevaluation";

-- EMAILS
INSERT INTO EMAILS (adresseMail)
SELECT t."mail"
FROM (
    SELECT DISTINCT "email" AS "mail" 
    FROM ETUDIANTS_TEMP
    WHERE "email" IS NOT NULL
    UNION
    SELECT DISTINCT "emailperso" AS "mail" 
    FROM ETUDIANTS_TEMP
    WHERE "emailperso" IS NOT NULL
    UNION
    SELECT DISTINCT "email" AS "mail"
    FROM UTILISATEURS_TEMP
    WHERE "email" IS NOT NULL
) t;

-- UTILISATEURS (Base)
INSERT INTO UTILISATEURS (idUtilisateur, nom, prenom, adresseMail, idBureau) 
SELECT DISTINCT "idutilisateur", "nom", "prenom", "email", "numbureau" 
FROM UTILISATEURS_TEMP
WHERE "idutilisateur" IS NOT NULL;

-- Insérer les enseignants manquants dans UTILISATEURS
INSERT INTO UTILISATEURS (idUtilisateur, nom, prenom)
SELECT DISTINCT "idenseignantresponsable", "nomenseignantresponsable", "prenomenseignantresponsable"
FROM COURS_ENSEIGNANTS_TEMP
WHERE "idenseignantresponsable" IS NOT NULL 
AND "idenseignantresponsable" NOT IN (SELECT idUtilisateur FROM UTILISATEURS);

-- Insérer les intervenants manquants dans UTILISATEURS
INSERT INTO UTILISATEURS (idUtilisateur, nom, prenom)
SELECT DISTINCT "idintervenant", "nomintervenant", "prenomintervenant"
FROM COURS_ENSEIGNANTS_TEMP
WHERE "idintervenant" IS NOT NULL 
AND "idintervenant" NOT IN (SELECT idUtilisateur FROM UTILISATEURS);

-- ENSEIGNANTS
INSERT INTO ENSEIGNANTS (idUtilisateur, typeEnseignant) 
SELECT DISTINCT "idutilisateur", "typeenseignant" 
FROM UTILISATEURS_TEMP
WHERE "typeenseignant" IS NOT NULL;

-- ENSEIGNANTS (sans type d'enseignant)
INSERT INTO ENSEIGNANTS (idUtilisateur) 
SELECT DISTINCT "idenseignantresponsable"
FROM COURS_ENSEIGNANTS_TEMP
WHERE "idenseignantresponsable" IS NOT NULL 
AND "idenseignantresponsable" NOT IN (SELECT idUtilisateur FROM ENSEIGNANTS);

-- DEPARTEMENTS
INSERT INTO DEPARTEMENTS (nomDepartement)
SELECT DISTINCT "dept_naissance" 
FROM ETUDIANTS_TEMP
WHERE "dept_naissance" IS NOT NULL;

-- INDICATIFS
INSERT INTO INDICATIFS (indicatifCode)
SELECT DISTINCT "codepostallycee" 
FROM ETUDIANTS_TEMP
WHERE "codepostallycee" IS NOT NULL;

-- CODE_POSTAL
INSERT INTO CODE_POSTAL (NUMCODE)
SELECT DISTINCT "codepostaldomicile" 
FROM ETUDIANTS_TEMP
WHERE "codepostaldomicile" IS NOT NULL;

-- VILLES (Lycée)
INSERT INTO VILLES (idVille, nomVille, indicatifCode)
SELECT seq_villes.NEXTVAL, t."ville", t."code"
FROM (
    SELECT "villelycee" AS "ville", MAX("codepostallycee") AS "code"
    FROM ETUDIANTS_TEMP
    LEFT JOIN INDICATIFS i ON i.INDICATIFCODE = "codepostallycee" 
    WHERE "villelycee" IS NOT NULL
    GROUP BY "villelycee"
) t;

-- VILLES (Domicile)
MERGE INTO "VILLES" v
USING (
    SELECT DISTINCT "villedomicile", "paysdomicile"
    FROM ETUDIANTS_TEMP
    WHERE "villedomicile" IS NOT NULL AND "paysdomicile" IS NOT NULL
) src
ON (v.nomVille = src."villedomicile")
WHEN MATCHED THEN
    UPDATE SET nomPays = src."paysdomicile"
WHEN NOT MATCHED THEN
    INSERT (idVille, nomVille, nomPays)
    VALUES (seq_villes.NEXTVAL, src."villedomicile", src."paysdomicile");

-- VILLES (Naissance)
MERGE INTO "VILLES" v
USING (
    SELECT DISTINCT "lieu_naissance", "dept_naissance"
    FROM ETUDIANTS_TEMP
    WHERE "lieu_naissance" IS NOT NULL AND "dept_naissance" IS NOT NULL
) src
ON (v.nomVille = src."lieu_naissance")  
WHEN MATCHED THEN
    UPDATE SET nomDepartement = src."dept_naissance"
WHEN NOT MATCHED THEN
    INSERT (idVille, nomVille, nomDepartement)
    VALUES (seq_villes.NEXTVAL, src."lieu_naissance", src."dept_naissance");

-- VILLES (Suppression de doublons)


-- ADRESSES
INSERT INTO ADRESSES (idAdresse, nomAdresse, idVille, numCode)
SELECT 
    seq_adresses.NEXTVAL, 
    t."domicile", 
    t."IDVILLE", 
    t."codepostaldomicile"
FROM (
    SELECT DISTINCT e."domicile", v."IDVILLE", e."codepostaldomicile"
    FROM ETUDIANTS_TEMP e
    JOIN VILLES v ON v.nomVille = e."villedomicile"
    WHERE e."domicile" IS NOT NULL
) t;

-- LYCEES
INSERT INTO LYCEES (codeLycee, nomLycee, idVille)
SELECT e."codelycee", 
	MAX(e."nomlycee") AS "nomlycee",
    MAX(v."IDVILLE") AS "IDVILLE"
FROM "ETUDIANTS_TEMP" e
LEFT JOIN VILLES v ON v.nomVille = e."villelycee"
WHERE e."codelycee" IS NOT NULL
GROUP BY e."codelycee";

-- ADMISSIONS
INSERT INTO ADMISSIONS (idAdmission, anneeAdmission, idTypeBac, codeLycee)
SELECT DISTINCT e."idadmission", e."anneeadmission", t."IDTYPEBAC", e."codelycee"
FROM ETUDIANTS_TEMP e
LEFT JOIN TYPES_BACS t ON t.nomTypeBac = e."bac"
WHERE e."idadmission" IS NOT NULL;

-- ÉTUDIANTS
INSERT INTO ETUDIANTS (
    idEtudiant, nom, prenom, civilite, dateNaissance, 
    nationalite, telephone, telephoneMobile, 
    etreBoursier, idAdmission, idVille
)
SELECT 
    "idetudiant", 
    MAX("nom"), 
    MAX("prenom"), 
    MAX("civilite"), 
    MAX(TO_DATE("date_naissance", 'YYYY-MM-DD')),
    MAX("nationalite"), 
    MAX("telephone"), 
    MAX("telephonemobile"),
    MAX(CASE WHEN "boursier" IN ('true') THEN 1 ELSE 0 END),
    MAX("idadmission"), 
    MAX(idVille)
FROM ETUDIANTS_TEMP
LEFT JOIN VILLES ON nomVille = "lieu_naissance"
WHERE "idetudiant" IS NOT NULL
GROUP BY "idetudiant";

-- Ajout sécurité si des étudiants sont dans les cours mais pas dans etudiants.csv
INSERT INTO ETUDIANTS (idEtudiant)
SELECT DISTINCT "idetudiant" 
FROM INSCRIPTIONS_ETUDIANT_COURS_TP
WHERE "idetudiant" NOT IN (SELECT idEtudiant FROM ETUDIANTS)
AND "idetudiant" IS NOT NULL;

-- COURS
INSERT INTO COURS (idCours, idEnseignant, idSemestre, idIntervenant) 
SELECT "idcours", MAX("idenseignantresponsable"), MAX("idsemestre"), MAX("idintervenant")
FROM COURS_ENSEIGNANTS_TEMP
WHERE "idcours" IS NOT NULL
GROUP BY "idcours";

-- NOTER
INSERT INTO NOTER (idEtudiant, idCours, idEvaluation, note) 
SELECT 
    "idetudiant", 
    "idcours", 
    "idevaluation", 
    MAX("note") AS "note"
FROM NOTES_TEMP
WHERE "idetudiant" IS NOT NULL 
AND "idcours" IS NOT NULL 
AND "idevaluation" IS NOT NULL
GROUP BY "idetudiant", "idcours", "idevaluation";

-- PRENDRE
INSERT INTO PRENDRE (idEtudiant, idCours) 
SELECT DISTINCT "idetudiant", "idcours" 
FROM INSCRIPTIONS_ETUDIANT_COURS_TP
WHERE "idetudiant" IS NOT NULL AND "idcours" IS NOT NULL
AND "idetudiant" IN (SELECT idEtudiant FROM ETUDIANTS)
AND "idcours" IN (SELECT idCours FROM COURS);

-- ABSENCES
INSERT INTO "ABSENCES" ("IDABSENCE", "IDETUDIANT", "IDCOURS", "DATE_ABSENCE", "MOTIF", "ESTABSENT", "ESTJUSTIFIEE", "MATINAPREM") 
SELECT 
    seq_absences.NEXTVAL,
    "idetudiant", 
    "idcours", 
    TO_DATE("jourabsence", 'YYYY-MM-DD'), 
    "motifabsence", 
    CASE WHEN "ESTABS" = 'true' THEN 1 ELSE 0 END,
    CASE WHEN "estjust" = 'true' THEN 1 ELSE 0 END,
    CASE WHEN "matin" = 'true' THEN 1 ELSE 0 END
FROM "ABSENCES_TEMP"
WHERE "idetudiant" IS NOT NULL 
AND "jourabsence" IS NOT NULL;

-- AVOIR_ROLE
INSERT INTO AVOIR_ROLE (idUtilisateur, idRole)
SELECT DISTINCT "idutilisateur", "role" 
FROM UTILISATEURS_TEMP
WHERE "idutilisateur" IS NOT NULL AND "role" IS NOT NULL;

-- AVOIR (Specialites)
INSERT INTO AVOIR (idAdmission, idSpecialite)
SELECT DISTINCT "idadmission", "specialite" 
FROM ETUDIANTS_TEMP
WHERE "idadmission" IS NOT NULL AND "specialite" IS NOT NULL;

-- MATIERES ET NOTES DU LYCEE
INSERT INTO MATIERES_LYCEE (idMatiereL, nomMatiereL) VALUES ('MATH', 'Mathématiques');
INSERT INTO MATIERES_LYCEE (idMatiereL, nomMatiereL) VALUES ('PHYS', 'Physique');
INSERT INTO MATIERES_LYCEE (idMatiereL, nomMatiereL) VALUES ('ANGL', 'Anglais');
INSERT INTO MATIERES_LYCEE (idMatiereL, nomMatiereL) VALUES ('FRAN', 'Français');

INSERT INTO AVOIR_NOTE (idAdmission, idMatiereL, note)
SELECT "idadmission", 'MATH', MAX("math") 
FROM ETUDIANTS_TEMP
WHERE "idadmission" IS NOT NULL 
AND "math" IS NOT NULL 
GROUP BY "idadmission";

INSERT INTO AVOIR_NOTE (idAdmission, idMatiereL, note)
SELECT "idadmission", 'PHYS', MAX("physique") 
FROM ETUDIANTS_TEMP
WHERE "idadmission" IS NOT NULL 
AND "physique" IS NOT NULL
GROUP BY "idadmission";

INSERT INTO AVOIR_NOTE (idAdmission, idMatiereL, note)
SELECT "idadmission", 'ANGL', MAX("anglais") 
FROM ETUDIANTS_TEMP
WHERE "idadmission" IS NOT NULL 
AND "anglais" IS NOT NULL
GROUP BY "idadmission";

INSERT INTO AVOIR_NOTE (idAdmission, idMatiereL, note)
SELECT "idadmission", 'FRAN', MAX("francais") 
FROM ETUDIANTS_TEMP 
WHERE "idadmission" IS NOT NULL 
AND "francais" IS NOT NULL
GROUP BY "idadmission";

-- APPARTENIR
INSERT INTO APPARTENIR (idEtudiant, idGroupe)
SELECT DISTINCT "idetudiant", "idgroupe" 
FROM "GROUPES_TEMP"
WHERE "idetudiant" IS NOT NULL AND "idgroupe" IS NOT NULL;

-- ENSEIGNER
INSERT INTO ENSEIGNER (idUE, codeModule, idCours)
SELECT DISTINCT "idue", "codemodule", "idcours"
FROM "COURS_ENSEIGNANTS_TEMP"
WHERE "idue" IS NOT NULL 
AND "codemodule" IS NOT NULL 
AND "idcours" IS NOT NULL;

-- ETRE_INSCRIT
INSERT INTO ETRE_INSCRIT (idEtudiant, idSemestre, idFormation, etatInscription, promotion)
SELECT DISTINCT "idetudiant", "idsemestre", "codetypeformation", "etatinscription", "promotion"
FROM INSCRIPTIONS_ETUDIANT_SEM_TEMP
WHERE "idetudiant" IS NOT NULL 
AND "idsemestre" IS NOT NULL 
AND "codetypeformation" IS NOT NULL;

-- POSSEDER_MAIL
INSERT INTO POSSEDER_MAIL (idEtudiant, adresseMail)
SELECT DISTINCT t."idetudiant", m."ADRESSEMAIL"
FROM (
    SELECT "idetudiant", "email" AS "mail" 
    FROM ETUDIANTS_TEMP 
    WHERE "email" IS NOT NULL
    UNION
    SELECT "idetudiant", "emailperso" AS "mail" 
    FROM ETUDIANTS_TEMP 
    WHERE "emailperso" IS NOT NULL
) t
JOIN EMAILS m ON m.adresseMail = t."mail";

-- RESIDER
INSERT INTO RESIDER (idEtudiant, idAdresse, libelleAdresse)
SELECT DISTINCT e."idetudiant", a."IDADRESSE", e."typeadresse"
FROM ETUDIANTS_TEMP e
JOIN VILLES v ON v.nomVille = e."villedomicile"
JOIN ADRESSES a ON a.nomAdresse = e."domicile" 
               AND a.idVille = v.idVille 
               AND a.numCode = e."codepostaldomicile"
WHERE e."idetudiant" IS NOT NULL;