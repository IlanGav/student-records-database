-- Data-quality check: students whose semester average is negative.
-- Uses the MoyenneSemestres view defined below, so run it after the views.
SELECT 
    e.idEtudiant,
    e.nom,
    e.prenom,
    m.idSemestre,
    ROUND(m.moyGenerale, 2) AS moyenneNegative
FROM MoyenneSemestres m
JOIN Etudiants e ON m.idEtudiant = e.idEtudiant
WHERE m.moyGenerale < 0
ORDER BY m.moyGenerale ASC;

/* Part 1: database views */

-- Ranking of the students in each semester

-- View that removes negative marks (placeholders for missing marks)
CREATE OR REPLACE VIEW NotesEvaluations AS
SELECT 
    idEtudiant, 
    idCours, 
    idEvaluation,
    note
FROM Noter
WHERE note >= 0; 

-- Average mark per module
CREATE OR REPLACE VIEW MoyenneModules AS
SELECT 
    n.idEtudiant,
    c.idSemestre,
    e.codeModule,
    m.coefficientModule,
    AVG(n.note) AS moyModule
FROM NotesEvaluations n
JOIN Cours c ON n.idCours = c.idCours
JOIN Enseigner e ON c.idCours = e.idCours
JOIN Modules m ON e.codeModule = m.codeModule
GROUP BY n.idEtudiant, c.idSemestre, e.codeModule, m.coefficientModule;

-- Weighted average per semester, computed from the module averages
CREATE OR REPLACE VIEW MoyenneSemestres AS
SELECT 
    idEtudiant,
    idSemestre,
    SUM(moyModule * coefficientModule) / SUM(coefficientModule) AS moyGenerale
FROM MoyenneModules
GROUP BY idEtudiant, idSemestre;

CREATE OR REPLACE VIEW ClassementEtudiants AS
SELECT 
    idSemestre,
    idEtudiant,
    moyGenerale,
    RANK() OVER (PARTITION BY idSemestre ORDER BY moyGenerale DESC) AS classement
FROM MoyenneSemestres;  


-- Star sign of each student, derived from the date of birth
CREATE OR REPLACE VIEW SigneAstrologiqueEtudiants AS
SELECT 
    idEtudiant, 
    CASE 
        WHEN TO_CHAR(dateNaissance, 'MMDD') BETWEEN '0321' AND '0419' THEN 'Bélier'
        WHEN TO_CHAR(dateNaissance, 'MMDD') BETWEEN '0420' AND '0520' THEN 'Taureau'
        WHEN TO_CHAR(dateNaissance, 'MMDD') BETWEEN '0521' AND '0620' THEN 'Gémeaux'
        WHEN TO_CHAR(dateNaissance, 'MMDD') BETWEEN '0621' AND '0722' THEN 'Cancer'
        WHEN TO_CHAR(dateNaissance, 'MMDD') BETWEEN '0723' AND '0822' THEN 'Lion'
        WHEN TO_CHAR(dateNaissance, 'MMDD') BETWEEN '0823' AND '0922' THEN 'Vierge'
        WHEN TO_CHAR(dateNaissance, 'MMDD') BETWEEN '0923' AND '1022' THEN 'Balance'
        WHEN TO_CHAR(dateNaissance, 'MMDD') BETWEEN '1023' AND '1121' THEN 'Scorpion'
        WHEN TO_CHAR(dateNaissance, 'MMDD') BETWEEN '1122' AND '1221' THEN 'Sagittaire'
        WHEN TO_CHAR(dateNaissance, 'MMDD') BETWEEN '0120' AND '0218' THEN 'Verseau'
        WHEN TO_CHAR(dateNaissance, 'MMDD') BETWEEN '0219' AND '0320' THEN 'Poisson'
        ELSE 'Capricorne'
    END AS signeAstrologique
FROM Etudiants;

CREATE OR REPLACE VIEW MoyenneParSignes AS
SELECT
    ens.codeModule,
    astro.signeAstrologique,
    ROUND(AVG(n.note), 2) AS moyenne
FROM NotesEvaluations n
JOIN SigneAstrologiqueEtudiants astro ON n.idEtudiant = astro.idEtudiant
JOIN Enseigner ens ON n.idCours = ens.idCours
GROUP BY ens.codeModule, astro.signeAstrologique;


-- Averages by type of baccalaureate
CREATE OR REPLACE VIEW MoyBacs AS
SELECT 
    ens.codeModule,
    tb.nomTypeBac,
    ROUND(AVG(n.note), 2) AS moyenne
FROM NotesEvaluations n 
JOIN Etudiants e ON n.idEtudiant = e.idEtudiant
JOIN Admissions adm ON e.idAdmission = adm.idAdmission
JOIN Types_Bacs tb ON adm.idTypeBac = tb.idTypeBac
JOIN Enseigner ens ON n.idCours = ens.idCours
GROUP BY ens.codeModule, tb.nomTypeBac;


-- Average mark given by each teacher
CREATE OR REPLACE VIEW MoyenneEnseignant AS
SELECT 
    u.idUtilisateur,
    u.nom,
    u.prenom,
    ROUND(AVG(n.note), 2) AS moyenneObtenue
FROM NotesEvaluations n
JOIN Cours c ON n.idCours = c.idCours
JOIN Utilisateurs u ON c.idEnseignant = u.idUtilisateur
GROUP BY u.idUtilisateur, u.nom, u.prenom;


-- Number of absences per month and per year
CREATE OR REPLACE VIEW AbsencesParMois AS
SELECT 
    TO_CHAR(date_absence, 'YYYY') AS annee,
    TO_CHAR(date_absence, 'MM') AS mois,
    COUNT(*) AS nombreAbsences
FROM ABSENCES [cite: 525, 716]
WHERE estAbsent = 1
GROUP BY TO_CHAR(date_absence, 'YYYY'), TO_CHAR(date_absence, 'MM')
ORDER BY annee DESC, mois ASC;


/* Part 2: views for the statistics report */


-- Dataset used in the statistics deliverable
CREATE OR REPLACE VIEW LivrableStats AS
SELECT 
    e.idEtudiant,
    e.civilite, 
    e.etreBoursier,
    v.nomVille AS villeNaissance,
    v.nomDepartement AS deptNaissance,
    tb.nomTypeBac,
    adm.anneeAdmission,
    m.codeModule,
    m.nomModule,
    n.note,
    eval.noteMaximale
FROM Etudiants e
JOIN Admissions adm ON e.idAdmission = adm.idAdmission
JOIN Types_Bacs tb ON adm.idTypeBac = tb.idTypeBac
LEFT JOIN Villes v ON e.idVille = v.idVille
LEFT JOIN NotesEvaluations n ON e.idEtudiant = n.idEtudiant
LEFT JOIN Evaluations eval ON n.idEvaluation = eval.idEvaluation
LEFT JOIN Cours c ON n.idCours = c.idCours
LEFT JOIN Enseigner ens ON c.idCours = ens.idCours
LEFT JOIN Modules m ON ens.codeModule = m.codeModule;

-- Recruitment profile per year (type of baccalaureate and specialty)
CREATE OR REPLACE VIEW LivrableStats_Recrutement AS
SELECT 
    e.idEtudiant,
    adm.anneeAdmission,
    tb.nomTypeBac,
    spec.nomSpecialite
FROM Etudiants e
JOIN Admissions adm ON e.idAdmission = adm.idAdmission
LEFT JOIN Types_Bacs tb ON adm.idTypeBac = tb.idTypeBac
LEFT JOIN Avoir av ON adm.idAdmission = av.idAdmission
LEFT JOIN Specialites spec ON av.idSpecialite = spec.idSpecialite;

-- Yearly absence summary per student (total, excused, unexcused)
CREATE OR REPLACE VIEW LivrableStats_Absences AS
SELECT 
    idEtudiant,
    TO_CHAR(date_absence, 'YYYY') AS anneeSemestre,
    SUM(estAbsent) AS totalAbsences,
    SUM(CASE WHEN estJustifiee = 1 THEN 1 ELSE 0 END) AS absencesJustifiees,
    SUM(CASE WHEN estJustifiee = 0 THEN 1 ELSE 0 END) AS absencesNonJustifiees
FROM Absences
WHERE estAbsent = 1
GROUP BY idEtudiant, TO_CHAR(date_absence, 'YYYY');


/* Part 3: views for the management report */


-- Modules ranked by pass rate
CREATE OR REPLACE VIEW SuccesEnseignements AS
SELECT 
    m.codeModule,
    m.nomModule,
    ROUND(AVG(n.note), 2) AS moyennePedagogique,
    COUNT(n.note) AS nbrNotes
FROM NotesEvaluations n
JOIN COURS c ON n.idCours = c.idCours
JOIN ENSEIGNER e ON c.idCours = e.idCours
JOIN MODULES m ON e.codeModule = m.codeModule
GROUP BY m.codeModule, m.nomModule
ORDER BY moyennePedagogique DESC;


-- Results compared between year groups
CREATE OR REPLACE VIEW SuccesParPromotions AS
SELECT 
    ins.promotion,
    ROUND(AVG(ms.moyGenerale), 2) AS moyenneGeneraleProm
FROM MoyenneSemestres ms
JOIN ETRE_INSCRIT ins ON ms.idEtudiant = ins.idEtudiant AND ms.idSemestre = ins.idSemestre
GROUP BY ins.promotion
ORDER BY moyenneGeneraleProm DESC;


-- Final overall average by star sign
CREATE OR REPLACE VIEW BilanPedagogiqueAstrologique AS
SELECT 
    astro.signeAstrologique,
    ROUND(AVG(ms.moyGenerale), 2) AS moyenneGenerale,
    COUNT(DISTINCT ms.idEtudiant) AS nbrEtudiants
FROM MoyenneSemestres ms
JOIN SigneAstrologiqueEtudiants astro ON ms.idEtudiant = astro.idEtudiant
WHERE ms.moyGenerale >= 0
GROUP BY astro.signeAstrologique
ORDER BY moyenneGenerale DESC;


-- Overall pass rate of the IUT (average >= 10/20)
CREATE OR REPLACE VIEW TauxReussiteGlobal AS    
SELECT 
    COUNT(CASE WHEN moyGenerale >= 10 THEN 1 END) AS etudiantsAdmis,
    COUNT(*) AS totalEtudiants,
    ROUND((COUNT(CASE WHEN moyGenerale >= 10 THEN 1 END) / COUNT(*)) * 100, 2) AS tauxReussitePourcentage
FROM MoyenneSemestres
WHERE moyGenerale >= 0;