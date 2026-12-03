<%-- 
    Document   : usuarios_alt.jsp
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
        <title>SAE-CTA - Alterar Atendimento</title>
    </head>
    <body>
        <div class="container medio">
            <h2>Alterar Atendimento</h2>

        <%
            request.setCharacterEncoding("UTF-8"); //Encoding "UTF-8"  (SEMPRE a primeira linha)

            // Instância obj. / Entrada (só os campos editáveis)
            Atendimentos atend = new Atendimentos(
                    Integer.parseInt(request.getParameter("id_atendimento")),
                    0, 0,
                    request.getParameter("tipo_atendimento"),
                    request.getParameter("motivo"),
                    "ABERTO",
                    request.getParameter("observacao"),
                    request.getParameter("prioridade"));

            AtendimentosDAO atendDAO = new AtendimentosDAO();

            boolean alterou = atendDAO.alterar(atend);

            if(alterou){
        %>

            <%-- A senha nunca é exibida, só se foi trocada ou mantida --%>
            <dl class="dados">
                <dt>ID do Atendimento</dt>
                <dd><%= atend.getIdAtendimento() %></dd>

                <dt>Tipo</dt>
                <dd><%= atend.getTipoAtendimento() %></dd>

                <dt>Motivo</dt>
                <dd><%= atend.getMotivo() %></dd>

                <dt>Observação</dt>
                <dd><%= atend.getObservacao() %></dd>

                <dt>Prioridade</dt>
                <dd><%= atend.getPrioridade() %></dd>

                <%
                    } else {
                %>
            </dl>

            <div class="acoes">

                <a href="javascript:history.back()" class="botao botao-primario">
                    Voltar
                </a>

                <a href="../index.jsp" class="botao botao-secundario">
                    Menu
                </a>

            </div>
        </div>
    </body>
</html>