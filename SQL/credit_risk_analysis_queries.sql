USE credit_risk;
GO
--Voir les données
SELECT TOP 10 * FROM application_train_clean;

-- Compter les clients
SELECT COUNT(*) AS nb_client FROM application_train_clean;

--Repartition du défaut
SELECT 
	TARGET, 
	COUNT(*) AS nb_client 
FROM application_train_clean
GROUP BY TARGET;

--Taux de défaut global
SELECT
	ROUND(
		SUM(CASE WHEN TARGET='1' THEN 1 ELSE 0 END)
		*100/COUNT(*),
		2
	) AS taux_defaut
FROM application_train_clean;

--Age moyen delon le défaut
SELECT
	TARGET,
	AVG(CAST(AGE AS FLOAT)) AS age_moyen
FROM application_train_clean
GROUP BY TARGET;

--Revenu moyen suivant le défaut
SELECT
	TARGET,
	AVG(CAST(AMT_INCOME_TOTAL AS FLOAT)) AS revenu_moyen
FROM application_train_clean
GROUP BY TARGET;

--montant du crédit moyen
SELECT
	TARGET,
	AVG(CAST(AMT_CREDIT AS FLOAT)) AS credit_moyen
FROM application_train_clean
GROUP BY TARGET;

--defaut selon le sexe
SELECT
	CODE_GENDER,
	COUNT(*) AS nombre_clients,
	ROUND(AVG(CAST(TARGET AS FLOAT))*100,2) AS taux_defaut
FROM application_train_clean
GROUP BY CODE_GENDER
ORDER BY taux_defaut DESC; 

--defaut selon le type de contrat
SELECT
	NAME_CONTRACT_TYPE,
	COUNT(*) AS  nb_clients,
	ROUND(AVG(CAST(TARGET AS FLOAT)) * 100,2) AS taux_defaut
FROM application_train_clean
GROUP BY NAME_CONTRACT_TYPE
ORDER BY taux_defaut DESC;

--defaut selon l'education
SELECT 
	NAME_EDUCATION_TYPE,
	COUNT(*) AS nombre_clients,
	ROUND(AVG(CAST(TARGET AS FLOAT))*100,2) AS taux_defaut
FROM application_train_clean
GROUP BY NAME_EDUCATION_TYPE
ORDER BY taux_defaut DESC;

--Defaut selon la situation familiale
SELECT
	NAME_FAMILY_STATUS,
	COUNT(*) AS nb_clients,
	ROUND(AVG(CAST(TARGET AS FLOAT))*100,2) AS taux_defaut
FROM application_train_clean
GROUP BY NAME_FAMILY_STATUS
ORDER BY taux_defaut DESC;

--defaut selon la profession
SELECT
	NAME_FAMILY_STATUS,
	COUNT(*) AS nb_clients,
	ROUND(AVG(CAST(TARGET AS FLOAT)) * 100,2) AS taux_defaut
FROM application_train_clean
GROUP BY NAME_FAMILY_STATUS
ORDER BY taux_defaut DESC;

--defaut selon la profession
SELECT
	OCCUPATION_TYPE,
	COUNT(*) AS nb_client,
	ROUND(AVG(CAST(TARGET AS FLOAT))*100,2) AS taux_defaut
FROM application_train_clean
GROUP BY OCCUPATION_TYPE
ORDER BY taux_defaut DESC ;

--TOP 10 des professions les plus risquées
SELECT TOP 10
	OCCUPATION_TYPE,
	COUNT(*) AS nb_clients,
	ROUND(AVG(CAST(TARGET AS FLOAT))*100,2) AS taux_defaut
FROM application_train_clean
GROUP BY OCCUPATION_TYPE
ORDER BY taux_defaut DESC;

--revenu min, max et moyen
SELECT
	MIN(CAST(AMT_INCOME_TOTAL AS FLOAT)) AS revenu_min,
	MAX(CAST(AMT_INCOME_TOTAL AS FLOAT)) AS revenu_max,
	AVG(CAST(AMT_INCOME_TOTAL AS FLOAT)) AS revenu_moyen
FROM application_train_clean;

--credit min, max et moyen
SELECT
	MIN(CAST(AMT_CREDIT AS FLOAT)) AS credit_min,
	MAX(CAST(AMT_CREDIT AS FLOAT)) AS credit_max,
	AVG(CAST(AMT_CREDIT AS FLOAT)) AS credit_moyen
FROM application_train_clean;

USE credit_risk;
GO

--creation de vue

CREATE VIEW view_credit_risk_summary AS
SELECT 
	TARGET,
	COUNT(*) AS nb_clients,
	ROUND(AVG(CAST(AMT_INCOME_TOTAL AS FLOAT)),2) AS revenu_moyen,
	ROUND(AVG(CAST(AMT_CREDIT AS FLOAT)),2) AS credit_moyen,
	ROUND(AVG(CAST(AGE AS FLOAT)),2) AS age_moyen
FROM application_train_clean
GROUP BY TARGET;
GO

USE credit_risk;
GO

SELECT * FROM view_credit_risk_summary;