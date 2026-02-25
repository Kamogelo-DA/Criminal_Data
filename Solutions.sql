

South Africa Criminal Database – 30 SQL Questions (Questions Only)
USE [Crime_InvestigationDB]
--1. Display all records from the CriminalCases table.
SELECT*
FROM [Crime_InvestigationDB].[dbo].[south_africa_criminal_database]

--2. Count the total number of cases in the table.
SELECT 
	  COUNT(RecordID) AS TotalCases
FROM [Crime_InvestigationDB].[dbo].[south_africa_criminal_database];

--3. Count the number of cases in each province.
SELECT 
	  COUNT(RecordID) AS NoOfCasesPerProvince,
	  Province
FROM [Crime_InvestigationDB].[dbo].[south_africa_criminal_database]
GROUP BY Province

--4. Retrieve all cases where the crime type is Fraud.
SELECT*
FROM [Crime_InvestigationDB].[dbo].[south_africa_criminal_database]
WHERE CrimeType='Fraud'

--5. Count the number of cases for each crime type.
SELECT 
	 COUNT(RecordID) As NoOfCases,
	 CrimeType
FROM [Crime_InvestigationDB].[dbo].[south_africa_criminal_database]
GROUP BY CrimeType

--6. Display all cases classified as High or Critical risk.
SELECT*
FROM [Crime_InvestigationDB].[dbo].[south_africa_criminal_database]
WHERE RiskLevel IN ('High','Critical');

--7. Calculate the average Financial Score of all suspects.
SELECT	
	 AVG(FinancialScore),
	 FirstName,
	 LastName,
	 SouthAfricanID
FROM [Crime_InvestigationDB].[dbo].[south_africa_criminal_database]
GROUP BY FirstName,
		 LastName,
		 SouthAfricanID

--8. Find the highest Estimated Fraud Amount recorded.
SELECT TOP 1 *
FROM [Crime_InvestigationDB].[dbo].[south_africa_criminal_database]
ORDER BY EstimatedFraudAmount_ZAR DESC

9. Retrieve the top 10 cases with the highest Estimated Fraud Amount.
SELECT TOP 10 *
FROM [Crime_InvestigationDB].[dbo].[south_africa_criminal_database]
ORDER BY EstimatedFraudAmount_ZAR DESC

--10. Display all cases where the suspect was arrested.
SELECT*
FROM [Crime_InvestigationDB].[dbo].[south_africa_criminal_database]
WHERE CaseStatus='Convicted'

11. Count how many suspects were arrested versus not arrested.

12. Count the number of cases associated with each bank.
SELECT 
	COUNT(RecordID) As NoOfCases,
	BankInvolved
FROM [Crime_InvestigationDB].[dbo].[south_africa_criminal_database]
GROUP BY BankInvolved

13. Calculate the total Estimated Fraud Amount per province.
SELECT
	SUM(EstimatedFraudAmount_ZAR) As TotalAmountPerProvice,
	Province
FROM [Crime_InvestigationDB].[dbo].[south_africa_criminal_database]
GROUP BY Province

14. Retrieve all suspects older than 50 years.
SELECT*
FROM [Crime_InvestigationDB].[dbo].[south_africa_criminal_database]
WHERE Age>50

15. Calculate the average age of suspects per province.
SELECT
	AVG(Age) AS AvgAge,
	Province
FROM [Crime_InvestigationDB].[dbo].[south_africa_criminal_database]
GROUP BY Province

16. Display all cases recorded from 2020 onwards.

17. Count how many cases resulted in a Convicted status.
SELECT
	COUNT(RecordID)
FROM [Crime_InvestigationDB].[dbo].[south_africa_criminal_database]
WHERE CaseStatus='Convicted'

18. Retrieve all suspects with more than three previous offenses.
SELECT* 
FROM [Crime_InvestigationDB].[dbo].[south_africa_criminal_database]
WHERE PreviousOffenses>3

19. Show the distribution of cases by Risk Level.
20. Calculate the total Estimated Fraud Amount across all cases.
21. Identify the province with the highest number of cases.

--22. Retrieve the youngest suspect in the dataset.
SELECT TOP 1 *
FROM [Crime_InvestigationDB].[dbo].[south_africa_criminal_database]
ORDER BY Age ASC

--23. Retrieve the oldest suspect in the dataset.
SELECT TOP 1 *
FROM [Crime_InvestigationDB].[dbo].[south_africa_criminal_database]
ORDER BY Age DESC

--24. Count the number of cases handled by each investigating officer.
SELECT 
	AVG(RecordID) AS CasePerIO,
	InvestigatingOfficer
FROM [Crime_InvestigationDB].[dbo].[south_africa_criminal_database]
GROUP BY InvestigatingOfficer

25. Calculate the average Estimated Fraud Amount per crime type.
SELECT 
	AVG(EstimatedFraudAmount_ZAR) AS AvgAmountZar,
	CrimeType
FROM [Crime_InvestigationDB].[dbo].[south_africa_criminal_database]
GROUP BY CrimeType


26. Display all cases occurring in Gauteng province.
SELECT*  
FROM [Crime_InvestigationDB].[dbo].[south_africa_criminal_database]
WHERE Province='Gauteng'

27. Retrieve all Fraud cases classified as High risk.
SELECT*  
FROM [Crime_InvestigationDB].[dbo].[south_africa_criminal_database]
WHERE RiskLevel='High'

28. Count the number of cases per year based on CrimeDate.
SELECT 
	COUNT (RecordID),
	CrimeDate
FROM [Crime_InvestigationDB].[dbo].[south_africa_criminal_database]
GROUP BY CrimeDate

29. Display all suspects with a Financial Score below 500.
SELECT*  
FROM [Crime_InvestigationDB].[dbo].[south_africa_criminal_database]
WHERE FinancialScore<500

30. Identify the most common Crime Type in the dataset.
SELECT TOP 1
CrimeType,
	COUNT(RecordID) As CommonCrime
FROM [Crime_InvestigationDB].[dbo].[south_africa_criminal_database]
GROUP BY CrimeType
ORDER BY CrimeType DESC

