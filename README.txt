Trabalho Prático | DGT2811
Desenvolvimento Back-End
Corporativo com Java E Cloud

Projeto - CadastroEE

Implementação de sistema cadastral com interface Web, baseado nas tecnologias de Servlets, JPA e JEE.

Tecnologias

IDE NetBeans, Java, JDK, Jakarta EE, GlassFish, Bootstrap
Banco de dados SQL Server com o Management Studio.

Ambiente Usado

SQL Server: localhost\SQLEXPRESS
Banco: loja
Usuario: loja
Senha: loja
Tabela: produto
Pool GlassFish: SQLServerPool
JNDI: jdbc/loja
URL JDBC documentada: jdbc:sqlserver://localhost:1433;databaseName=loja;encrypt=true;trustServerCertificate=true;

Estrutura De Pastas

cadastroee-ejb: modulo EJB responsável pela entidade JPA Produto, pela interface local ProdutoFacadeLocal, pelo EJB ProdutoFacade e pelo arquivo persistence.xml.
cadastroee-war: modulo Web responsável pelos Servlets, JSPs e pelo "web.xml".
cadastroee-ear: modulo Enterprise Application responsável por empacotar o EJB, o WAR e as bibliotecas em CadastroEE.ear.
sql: scripts SQL Server para criar o database, a tabela produto e insert de alguns produtos.

Banco De Dados

Criar o database e usuário:
Utilzando o powershell, executar o seguinte comando
sqlcmd -S localhost\SQLEXPRESS -U loja -P loja -i .\sql\1_create_database.sql
Executar os demais comandos, para criar a tabela produto e inserir alguns produtos
sqlcmd -S localhost\SQLEXPRESS -U loja -P loja -i .\sql\2_create_table_produto.sql
sqlcmd -S localhost\SQLEXPRESS -U loja -P loja -i .\sql\3_insert_produtos.sql

Configuracao do GlassFish

Copiar o driver mssql-jdbc\*.jar para a pasta lib do GlassFish:
Utilzando o powershell, executar o seguinte comando
Copy-Item .\\caminho\\mssql-jdbc-13.4.0.jre11.jar $env:GF\_HOME\\lib\\

No ambiente usado, o driver foi validado em:
C:\\glassfish6\\glassfish\\lib\\mssql-jdbc-13.4.0.jre11.jar

Iniciar o dominio:
Utilzando o powershell, executar o seguinte comando
asadmin start-domain

Criando o pool JDBC

Utilzando o powershell, executar o seguinte comando
asadmin create-jdbc-connection-pool --datasourceclassname com.microsoft.sqlserver.jdbc.SQLServerDataSource --restype javax.sql.DataSource --property "serverName=localhost:portNumber=1433:databaseName=loja:user=loja:password=loja:encrypt=true:trustServerCertificate=true" SQLServerPool

Criando o recurso JNDI

Utilzando o powershell, executar o seguinte comando
asadmin create-jdbc-resource --connectionpoolid SQLServerPool jdbc/loja
Para testar, aindo no powershell
asadmin ping-connection-pool SQLServerPool

Comandos de verificacao

Utilzando o powershell, executar o seguinte comando
asadmin list-jdbc-connection-pools
asadmin list-jdbc-resources

Alguns problemas identificados

java não reconhecido: verificar instalação do JDK e variável JAVA\_HOME.
mvn não reconhecido: verificar instalação do Maven, variável MAVEN\_HOME e PATH.
asadmin não reconhecido: verificar instalação do GlassFish, variável GF\_HOME e PATH.
sqlcmd` não reconhecido: instalar Microsoft SQL Server Command Line Utilities e revisar o PATH.
Erro de login do usuário loja: confirmar se o login existe, esta habilitado e possui permissão no banco loja.
Erro de autenticação SQL Server: confirmar se o SQL Server esta em modo misto, permitindo autenticação SQL.
TCP/IP desativado: habilitar TCP/IP no SQL Server Configuration Manager.
Porta 1433: confirmar se a porta esta ativa e apontando para a instancia correta.
Driver mssql-jdbc ausente: copiar o JAR do Microsoft JDBC Driver para %GF\_HOME%\\lib e reiniciar o domínio.
JNDI jdbc/loja não encontrado: criar o recurso JDBC no GlassFish apontando para SQLServerPool.
Erro jakarta/javax: GlassFish 6 usa Jakarta EE; o projeto deve usar imports jakarta.\*, sem misturar com javax.\*.

