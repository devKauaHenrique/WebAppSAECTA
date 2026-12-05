<%-- 
    Document   : index.html
    Created on : 05 de dez. de 2026, 11:35:12
    Author     : Pedro Paulo
--%>

<%@page import="model.Exames"%>
<%@page import="model.DAO.ExamesDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <link href="../../styles/style.css" rel="stylesheet">
        <title>SAE-CTA - Alterar Status do Exame</title>
    </head>
    <body>
        <div class="container">
            <h2>Alterar Status do Exame</h2>
        <%
            request.setCharacterEncoding("UTF-8");

            // Entrada
            int id = Integer.parseInt(request.getParameter("id_exame"));
            String novoStatus = request.getParameter("novo_status");

            // Altera UMA vez só e guarda o resultado
            ExamesDAO exameDAO = new ExamesDAO();
            boolean alterou = exameDAO.alterarStatus(id, novoStatus);

            if (alterou) {
                Exames exame = exameDAO.consultarId(id);
        %>
            <div class="mensagem mensagem-sucesso">Status alterado com sucesso!</div>

            <dl class="dados">
                <dt>Exame nº:</dt>
                <dd><%= exame.getIdExame() %></dd>

                <dt>Paciente:</dt>
                <dd><%= exame.getNomePaciente() %></dd>

                <dt>Tipo de exame:</dt>
                <dd><%= exame.getTipoExame() %></dd>

                <dt>Novo status:</dt>
                <dd><%= exame.getStatus() %></dd>
            </dl>
        <%
            } else {
        %>
            <div class="mensagem mensagem-erro">
                Status não alterado. O exame pode estar concluído ou cancelado, ou o ID não existe.
            </div>
        <%
            }
        %>
            <div class="acoes">
                <a href="index.html" class="botao botao-primario">Alterar outro</a>
                <a href="../index.html" class="botao botao-secundario">Menu de Exames</a>
            </div>
        </div>
    </body>
</html>