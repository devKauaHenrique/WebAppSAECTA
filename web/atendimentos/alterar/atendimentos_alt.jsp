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
            request.setCharacterEncoding("UTF-8");
            
            int id = Integer.parseInt(request.getParameter("id_atendimento"));

            // Instância obj. / Entrada (só os campos editáveis)
            Atendimentos atend = new Atendimentos(
                    id, 
                    0,
                    0,
                    request.getParameter("tipo_atendimento"),
                    request.getParameter("motivo"),
                    "ABERTO",
                    request.getParameter("observacao"),
                    request.getParameter("prioridade"));

            AtendimentosDAO atendDAO = new AtendimentosDAO();

            boolean alterou = atendDAO.alterar(atend);

            if(alterou){
        %>
            <div class="mensagem mensagem-sucesso">
                Atendimento alterado com sucesso!
            </div>

        <%
            } else {
        %>
        
            <div class="mensagem mensagem-erro">
                Erro ao alterar o atendimento. 
                O atendimento pode estar encerrado ou o ID não existe.
            </div>

        <%
            }
        %>

            <%-- A senha nunca é exibida, só se foi trocada ou mantida --%>
            <dl class="dados">
                <dt>ID do Atendimento:</dt>
                <dd><%= atend.getIdAtendimento() %></dd>

                <dt>Tipo de Atendimento:</dt>
                <dd><%= atend.getTipoAtendimento() == null ? "—" : atend.getTipoAtendimento() %></dd>

                <dt>Motivo:</dt>
                <dd><%= atend.getMotivo() == null ? "—" : atend.getMotivo() %></dd>

                <dt>Observação:</dt>
                <dd><%= atend.getObservacao() == null ? "—" : atend.getObservacao() %></dd>

                <dt>Prioridade:</dt>
                <dd><%= atend.getPrioridade() == null ? "—" : atend.getPrioridade() %></dd>
            </dl>

            <div class="acoes">

            <% if (alterou) { %>

                <a href="index.html" class="botao botao-primario">
                    Alterar outro atendimento
                </a>

                <a href="../index.html" class="botao botao-secundario">
                    Menu de Atendimentos
                </a>


            <% } else { %>

                <a href="javascript:history.back()" class="botao botao-primario">
                    Voltar e corrigir
                </a>

                <a href="../index.html" class="botao botao-secundario">
                    Menu de Atendimentos
                </a>

            <% } %>

            </div>
        </div>
    </body>
</html>