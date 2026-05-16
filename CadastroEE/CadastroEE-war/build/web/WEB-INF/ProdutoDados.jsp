<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="cadastroee.model.Produto"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Dados do Produto</title>
    </head>
    <body>
        <h1>Dados do Produto</h1>
        <%
            Produto p = (Produto) request.getAttribute("produto");
            String acao = (p == null) ? "incluir" : "alterar";
        %>
        <form action="ServletProdutoFC" method="post">
            <input type="hidden" name="acao" value="<%= acao%>">
            <% if (p != null) {%>
            <input type="hidden" name="codigo" value="<%= p.getCodigo()%>">
            <% }%>

            <label>Nome:</label>
            <input type="text" name="nome" value="<%= (p != null) ? p.getNome() : ""%>">

            <label>Quantidade:</label>
            <input type="number" name="quantidade" value="<%= (p != null) ? p.getQuantidade() : ""%>">

            <label>Preço de Venda:</label>
            <input type="text" name="precoVenda" value="<%= (p != null) ? p.getPrecoVenda() : ""%>"><br>

            <input type="submit" value="<%= (p == null) ? "Adicionar Produto" : "Alterar Produto"%>">
        </form>
    </body>
</html>