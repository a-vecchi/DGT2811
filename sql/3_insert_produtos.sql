IF NOT EXISTS (SELECT 1 FROM dbo.produto)
BEGIN
    INSERT INTO dbo.produto (nome, quantidade, precoVenda) VALUES
        ('Banana', null, null),
        ('Pera', null, null),
        ('Maça', null, null);
END
GO