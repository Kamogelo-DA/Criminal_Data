IF NOT EXISTS (SELECT name FROM master.dbo.sysdatabases WHERE name='Crime_InvestigationDB')
BEGIN
CREATE DATABASE Crime_InvestigationDB
END
GO