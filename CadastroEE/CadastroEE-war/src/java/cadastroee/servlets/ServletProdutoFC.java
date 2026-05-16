package cadastroee.servlets;

import cadastroee.controller.ProdutoFacadeLocal;
import cadastroee.model.Produto;
import jakarta.ejb.EJB;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "ServletProdutoFC", urlPatterns = {"/ServletProdutoFC"})
public class ServletProdutoFC extends HttpServlet {

    @EJB
    private ProdutoFacadeLocal facade;

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String acao = request.getParameter("acao");
        if (acao == null) {
            acao = "listar";
        }

        String destino = "ProdutoLista.jsp";

        switch (acao) {
            case "listar" -> {
                request.setAttribute("listaProdutos", facade.findAll());
                destino = "ProdutoLista.jsp";
            }
            case "formIncluir" ->
                destino = "ProdutoDados.jsp";
            case "formAlterar" -> {
                Integer idAlt = Integer.valueOf(request.getParameter("codigo"));
                Produto pAlt = facade.find(idAlt);
                request.setAttribute("produto", pAlt);
                destino = "ProdutoDados.jsp";
            }
            case "excluir" -> {
                Integer idExc = Integer.valueOf(request.getParameter("codigo"));
                Produto pExc = facade.find(idExc);
                facade.remove(pExc);
                request.setAttribute("listaProdutos", facade.findAll());
                destino = "ProdutoLista.jsp";
            }
            case "alterar" -> {
                Integer idAtu = Integer.valueOf(request.getParameter("codigo"));
                Produto pAtu = facade.find(idAtu);
                pAtu.setNome(request.getParameter("nome"));
                pAtu.setQuantidade(Integer.valueOf(request.getParameter("quantidade")));
                pAtu.setPrecoVenda(Float.valueOf(request.getParameter("precoVenda")));
                facade.edit(pAtu);
                request.setAttribute("listaProdutos", facade.findAll());
                destino = "ProdutoLista.jsp";
            }
            case "incluir" -> {
                Produto pInc = new Produto();
                pInc.setNome(request.getParameter("nome"));
                pInc.setQuantidade(Integer.valueOf(request.getParameter("quantidade")));
                pInc.setPrecoVenda(Float.valueOf(request.getParameter("precoVenda")));
                facade.create(pInc);
                request.setAttribute("listaProdutos", facade.findAll());
                destino = "ProdutoLista.jsp";
            }
        }

        RequestDispatcher rd = request.getRequestDispatcher("/WEB-INF/" + destino);
        rd.forward(request, response);

    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }
}
