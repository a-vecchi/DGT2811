<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="cadastroee.model.Produto"%>
<!DOCTYPE html>
<html>
    <head>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">        
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js" integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI" crossorigin="anonymous"></script>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Dados do Produto</title>
    </head>
    <body class="container">
        <h1>Dados do Produto</h1>
        <%
            Produto p = (Produto) request.getAttribute("produto");
            String acao = (p == null) ? "incluir" : "alterar";
        %>
        <form action="ServletProdutoFC" method="post" class="form">
            <input type="hidden" name="acao" value="<%= acao%>">
            <% if (p != null) {%>
            <div class="mb-3">
                <input type="hidden" name="codigo" class="form-control" value="<%= p.getCodigo()%>">
            </div>
            <% }
                String botao = (p != null) ? "Alterar Produto" : "Adicionar Produto";
            %>

            <div class="mb-3">
                <label class="form-label">Nome:</label>
            </div>
            <div class="mb-3">
                <input type="text" name="nome" class="form-control" value="<%= (p != null) ? p.getNome() : ""%>">
            </div>

            <div class="mb-3">
                <label class="form-label">Quantidade:</label>
            </div>
            <div class="mb-3">
                <input type="number" name="quantidade" class="form-control" value="<%= (p != null) ? p.getQuantidade() : ""%>">
            </div>

            <div class="mb-3">
                <label class="form-label">Preço de Venda:</label>
            </div>
            <div class="mb-3">
                <input type="text" name="precoVenda" class="form-control" value="<%= (p != null) ? p.getPrecoVenda() : ""%>"><br>
            </div>

                <button type="submit" class="btn btn-success"><%=botao%></button>
        </form>
    </body>
</html>