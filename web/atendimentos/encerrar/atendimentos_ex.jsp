<%-- 
    Document   : atendimentos_ex.jsp
    Created on : 03 de dez. de 2026, 20:04:22
    Author     : Raquel Telles

    Recebe o ID digitado na tela de encerramento, pede ao AtendimentosDAO que
    encerre esse atendimento e mostra se deu certo ou não.
--%>

<%-- Imports usados nesta página --%>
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

            // Lê o ID enviado pelo formulário
            int id = Integer.parseInt(request.getParameter("id_atendimento"));
            
            // Chama o método encerrar(), que executa o UPDATE.
            AtendimentosDAO atendDAO = new AtendimentosDAO();

            if (atendDAO.encerrar(id)) {
                %>
                    <div class="mensagem mensagem-sucesso">Atendimento encerrado com sucesso!</div>
                <%
                    } else {
                %>
                    <div class="mensagem mensagem-erro">
                        Atendimento não encerrado.
                    </div>
                <%
                    }
        %>

            <div class="acoes">
            <% if (atendDAO.encerrar(id) == true) { %>
                <a href="index.html" class="botao botao-primario">Encerrar outro atendimento</a>
            <% } else { %>
                <a href="index.html" class="botao botao-primario">Tentar outro ID</a>
            <% } %>
                <a href="../index.html" class="botao botao-secundario">Menu de Atendimentos</a>
            </div>
        </div>
    </body>
</html>