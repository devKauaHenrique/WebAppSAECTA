<%-- 
    Document   : usuarios_ex.jsp
    Created on : 30 de nov. de 2026, 15:20:05
    Author     : Kauã Henrique
--%>

<%@page import="model.Atendimentos"%>
<%@page import="model.DAO.AtendimentosDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <link href="../../styles/style.css" rel="stylesheet">
        <title>SAE-CTA - Encerrar Atendimento</title>
    </head>
    <body>
        <div class="container">
            <h2>Encerrar Atendimento</h2>

        <%
            request.setCharacterEncoding("UTF-8");

            // Entrada
            int id = Integer.parseInt(request.getParameter("id_atendimento"));

            AtendimentosDAO atendDAO = new AtendimentosDAO();

            if (atendDAO.encerrar(id) == true) {
                out.println("<br> <b>Atendimento encerrado com sucesso!!!</b> ");
            } else {
                out.println("<br> <b>Atendimento NÃO encerrado.</b> ");
                out.println("<br> O id pode não existir ou o atendimento já está encerrado.");
            }
            %>

            <div class="acoes">
            <% if (atendDAO.encerrar(id) == true) { %>
                <a href="index.html" class="botao botao-primario">Excluir outro usuário</a>
            <% } else { %>
                <a href="index.html" class="botao botao-primario">Tentar outro ID</a>
            <% } %>
                <a href="../index.html" class="botao botao-secundario">Menu de Usuários</a>
            </div>
        </div>
    </body>
</html>