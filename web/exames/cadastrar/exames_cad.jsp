<%-- 
    Document   : index.jsp
    Created on : 05 de dez. de 2026, 10:39:53
    Author     : Pedro Paulo
--%>

<%@page import="java.text.SimpleDateFormat"%>
<%@page import="model.Exames"%>
<%@page import="model.DAO.ExamesDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <link href="../../styles/style.css" rel="stylesheet">
        <title>SAE-CTA - Solicitar Exame</title>
    </head>
    <body>
        <div class="container medio">
            <h2>Solicitar Exame</h2>
        <%
            request.setCharacterEncoding("UTF-8"); // SEMPRE a primeira linha

            // Instância objeto (id 0: o banco gera sozinho; status SOLICITADO e data: o banco preenche)
            Exames exame = new Exames(
                    0,
                    Integer.parseInt(request.getParameter("atendimento_id")),
                    request.getParameter("tipo_exame"),
                    request.getParameter("laboratorio"),
                    request.getParameter("observacoes"),
                    request.getParameter("profissional_solicitante"));

            // Gravar (o resultado é guardado UMA vez em uma variável)
            ExamesDAO exameDAO = new ExamesDAO();
            boolean solicitou = exameDAO.cadastrar(exame);

            if (solicitou) {
                // Busca de novo para trazer o nome do paciente e a data (JOIN)
                exame = exameDAO.consultarId(exame.getIdExame());
                SimpleDateFormat fmtData = new SimpleDateFormat("dd/MM/yyyy");
        %>
            <div class="mensagem mensagem-sucesso">Exame solicitado com sucesso!</div>

            <dl class="dados">
                <dt>Exame nº:</dt>
                <dd><%= exame.getIdExame() %></dd>

                <dt>Paciente:</dt>
                <dd><%= exame.getNomePaciente() %></dd>

                <dt>Tipo de exame:</dt>
                <dd><%= exame.getTipoExame() %></dd>

                <dt>Status:</dt>
                <dd><%= exame.getStatus() %></dd>

                <dt>Solicitado em:</dt>
                <dd><%= exame.getDataSolicitacao() == null ? "—" : fmtData.format(exame.getDataSolicitacao()) %></dd>
            </dl>
        <%
            } else {
        %>
            <div class="mensagem mensagem-erro">Exame não solicitado. Verifique se o atendimento existe.</div>
        <%
            }
        %>
            <div class="acoes">
                <a href="index.jsp" class="botao botao-primario">Solicitar outro</a>
                <a href="../index.html" class="botao botao-secundario">Menu de Exames</a>
            </div>
        </div>
    </body>
</html>