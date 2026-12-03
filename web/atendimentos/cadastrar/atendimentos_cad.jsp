<%-- 
    Document   : atendimentos_cad.jsp
    Created on : 03 de dez. de 2026, 19:39:31
    Author     : Raquel Telles
--%>

<%@page import="model.Usuarios"%>
<%@page import="model.Atendimentos"%>
<%@page import="model.DAO.AtendimentosDAO"%>
<%@page import="java.text.SimpleDateFormat"%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <link href="../../styles/style.css" rel="stylesheet">
        <title>SAE-CTA - Abrir Atendimento</title>
    </head>
    <body>
        <div class="container medio">
            <h2>Abrir Atendimento</h2>
        <%
            request.setCharacterEncoding("UTF-8");

            Usuarios logado = (Usuarios) session.getAttribute("usuarioLogado");

            if (logado == null) {
                out.println("<br> <b>Faça login antes de abrir um atendimento.</b> ");
            } else {
                // Instância objeto
                Atendimentos atend = new Atendimentos(
                        0,
                        Integer.parseInt(request.getParameter("paciente_id")),
                        logado.getIdUsuario(),
                        request.getParameter("tipo_atendimento"),
                        request.getParameter("motivo"),
                        "ABERTO",
                        request.getParameter("observacao"),
                        request.getParameter("prioridade"));
                
                SimpleDateFormat fmtData     = new SimpleDateFormat("dd/MM/yyyy");
                SimpleDateFormat fmtDataHora = new SimpleDateFormat("dd/MM/yyyy HH:mm:ss");

                // Abrir/Gravar atendimento
                AtendimentosDAO atendDAO = new AtendimentosDAO();
                boolean abriu = atendDAO.cadastrar(atend);
                
                if (abriu) {
                    atend = atendDAO.consultarId(atend.getIdAtendimento());
                }
                
                if (abriu) {
                %>
                    <div class="mensagem mensagem-sucesso">Atendimento aberto com sucesso!</div>
                <%
                    } else {
                %>
                    <div class="mensagem mensagem-erro">Atendimento NÃO aberto!</div>
                <%
                    }
                %>
                
                <%-- Todos os dados exibidos, exceto id, senha e data do cadastro --%>
                <dl class="dados">
                    <dt>Paciente:</dt>
                    <dd><%= atend.getNomePaciente()%></dd>

                    <dt>Responsável pelo Atendimento:</dt>
                    <dd><%= logado.getNome()%></dd>

                    <dt>Tipo de Atendimento:</dt>
                    <dd><%= atend.getTipoAtendimento() == null || atend.getTipoAtendimento().isEmpty() ? "—" : atend.getTipoAtendimento() %></dd>

                    <dt>Prioridade:</dt>
                    <dd><%= atend.getPrioridade() == null || atend.getPrioridade().isEmpty() ? "—" : atend.getPrioridade() %></dd>

                    <dt>Motivo:</dt>
                    <dd><%= atend.getMotivo() == null || atend.getMotivo().isEmpty() ? "—" : atend.getMotivo() %></dd>

                    <dt>Observação:</dt>
                    <dd><%= atend.getObservacao() == null ? "—" : atend.getObservacao() %></dd>

                    <% if (abriu && atend.getDataAtendimento() != null) { %>
                    <dt>Data do Atendimento:</dt>
                    <dd><%= fmtDataHora.format(atend.getDataAtendimento()) %></dd>
                    <% } %>
                </dl>
                
            <div class="acoes">
                <a href="index.jsp" class="botao botao-primario">Abrir outro</a>
                <a href="../index.html" class="botao botao-secundario">Menu de Atendimentos</a>
            </div>  
            <%
                } 
            %>
        </div>
    </body>
</html>