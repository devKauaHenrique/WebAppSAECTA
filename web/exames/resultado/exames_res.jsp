<%-- 
    Document   : index.html
    Created on : 05 de dez. de 2026, 11:21:36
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
        <title>SAE-CTA - Registrar Resultado</title>
    </head>
    <body>
        <div class="container medio">
            <h2>Registrar Resultado</h2>
        <%
            request.setCharacterEncoding("UTF-8"); // SEMPRE a primeira linha

            int id = Integer.parseInt(request.getParameter("id_exame"));

            // Data do resultado: se vier vazia, usa a data de hoje
            String dataStr = request.getParameter("data_resultado");
            java.util.Date dataResultado = new java.util.Date();
            if (dataStr != null && !dataStr.trim().isEmpty()) {
                dataResultado = java.sql.Date.valueOf(dataStr); // formato yyyy-MM-dd
            }

            // Instância objeto: só os campos do resultado
            Exames exame = new Exames();
            exame.setIdExame(id);
            exame.setResultado(request.getParameter("resultado"));
            exame.setDataResultado(dataResultado);
            exame.setLaboratorio(request.getParameter("laboratorio"));
            exame.setObservacoes(request.getParameter("observacoes"));

            ExamesDAO exameDAO = new ExamesDAO();
            boolean registrou = exameDAO.registrarResultado(exame);

            if (registrou) {
                // Busca de novo para mostrar os dados atualizados (JOIN com o paciente)
                exame = exameDAO.consultarId(id);
                SimpleDateFormat fmtData = new SimpleDateFormat("dd/MM/yyyy");
        %>
            <div class="mensagem mensagem-sucesso">Resultado registrado! O exame foi concluído.</div>

            <dl class="dados">
                <dt>Paciente:</dt>
                <dd><%= exame.getNomePaciente() %></dd>

                <dt>Tipo de exame:</dt>
                <dd><%= exame.getTipoExame() %></dd>

                <dt>Status:</dt>
                <dd><%= exame.getStatus() %></dd>

                <dt>Resultado:</dt>
                <dd><%= exame.getResultado() %></dd>

                <dt>Data do resultado:</dt>
                <dd><%= exame.getDataResultado() == null ? "—" : fmtData.format(exame.getDataResultado()) %></dd>
            </dl>
        <%
            } else {
        %>
            <div class="mensagem mensagem-erro">
                Resultado não registrado. O exame pode já estar concluído ou cancelado, ou o ID não existe.
            </div>
        <%
            }
        %>
            <div class="acoes">
                <a href="index.html" class="botao botao-primario">Registrar outro resultado</a>
                <a href="../index.html" class="botao botao-secundario">Menu de Exames</a>
            </div>
        </div>
    </body>
</html>