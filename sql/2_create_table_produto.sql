IF OBJECT_ID('dbo.produto', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.produto (
        codigo INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
        nome VARCHAR(40) NULL,
        quantidade INT NULL,
        precoVenda FLOAT NULL
    );
END
GO
