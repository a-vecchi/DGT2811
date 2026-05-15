IF DB_ID('loja') IS NULL
BEGIN
    CREATE DATABASE loja;
END
GO

USE master;
GO

IF NOT EXISTS (SELECT 1 FROM sys.sql_logins WHERE name = 'loja')
BEGIN
    CREATE LOGIN loja WITH PASSWORD = 'loja', CHECK_POLICY = OFF, CHECK_EXPIRATION = OFF;
END
GO

USE loja;
GO

IF NOT EXISTS (SELECT 1 FROM sys.database_principals WHERE name = 'loja')
BEGIN
    CREATE USER loja FOR LOGIN loja;
END
GO

IF IS_ROLEMEMBER('db_owner', 'loja') <> 1
BEGIN
    ALTER ROLE db_owner ADD MEMBER loja;
END
GO