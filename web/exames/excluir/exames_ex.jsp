<%-- 
    Document   : index.html
    Created on : 05 de dez. de 2026, 11:51:16
    Author     : Pedro Paulo
--%>

<%@page import="model.DAO.ExamesDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <link href="../../styles/style.css" rel="stylesheet">
        <title>SAE-CTA - Excluir Solicitação de Exame</title>
    </head>
    <body>
        <div class="container">
            <h2>Excluir Solicitação de Exame</h2>
        <%
            request.setCharacterEncoding("UTF-8");

            // Entrada
            int id = Integer.parseInt(request.getParameter("id_exame"));

            // Exclui UMA vez só e guarda o resultado (não chame o DAO de novo mais abaixo!)
            ExamesDAO exameDAO = new ExamesDAO();
            boolean excluiu = exameDAO.excluir(id);

            if (excluiu) {
        %>
            <div class="mensagem mensagem-sucesso">Solicitação excluída com sucesso!</div>
        <%
            } else {
        %>
            <div class="mensagem mensagem-erro">
                Solicitação não excluída. O ID pode não existir ou o exame já saiu do status SOLICITADO.
            </div>
        <%
            }
        %>
            <div class="acoes">
            <% if (excluiu) { %>
                <a href="index.html" class="botao botao-primario">Excluir outra</a>
            <% } else { %>
                <a href="index.html" class="botao botao-primario">Tentar outro ID</a>
            <% } %>
                <a href="../index.html" class="botao botao-secundario">Menu de Exames</a>
            </div>
        </div>
    </body>
</html>