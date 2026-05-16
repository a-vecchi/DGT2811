<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="cadastroee.model.Produto"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Listagem de Produtos</title>
    </head>
    <body>
        <h1>Listagem de Produtos</h1>
        <a href="ServletProdutoFC?acao=formIncluir">Novo Produto</a>
        <table border="1">
            <thead>
                <tr>
                    <th>Codigo</th>
                    <th>Nome</th>
                    <th>Quantidade</th>
                    <th>Preço de Venda</th>
                    <th>Opções</th>
                </tr>
            </thead>
            <tbody>
                <%
                    List<Produto> lista = (List<Produto>) request.getAttribute("listaProdutos");
                    if (lista != null) {
                        for (Produto p : lista) {
                %>
                <tr>
                    <td><%= p.getCodigo()%></td>
                    <td><%= p.getNome()%></td>
                    <td><%= p.getQuantidade()%></td>
                    <td><%= p.getPrecoVenda()%></td>
                    <td>
                        <a href="ServletProdutoFC?acao=formAlterar&codigo=<%= p.getCodigo()%>">Alterar</a>
                        <a href="ServletProdutoFC?acao=excluir&codigo=<%= p.getCodigo()%>" onclick="return confirm('Deseja excluir?')">Excluir</a>
                    </td>
                </tr>
                <%
                        }
                    }
                %>
            </tbody>
        </table>
    </body>
</html>