<%-- 
    Document   : consultas_cons_id.jsp
    Created on : 04 de dez. de 2026, 23:04:38
    Author     : Abner Ferreira

    Busca a consulta pelo ID e mostra o formulário de edição já preenchido
    com os dados atuais.
--%>

<%-- Import das classes usadas --%>
<%@page import="java.text.SimpleDateFormat"%>
<%@page import="model.Consultas"%>
<%@page import="model.DAO.ConsultasDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <link href="../../styles/style.css" rel="stylesheet">
        <title>SAE-CTA - Alterar Consulta</title>
    </head>
    <body>
        <div class="container medio">
            <h2>Alterar Consulta</h2>

        <%
            // O try/catch protege a página de erros inesperados
            try {

                // Lê o ID da consulta enviado pela tela de busca
                int id = Integer.parseInt(request.getParameter("id_consulta"));
                // Retorna o objeto preenchido
                Consultas cons = new ConsultasDAO().consultarId(id);

                // null = erro de banco; ID 0 = não encontrou.
                if (cons == null || cons.getIdConsulta() == 0) {
        %>
            <div class="mensagem mensagem-erro">Consulta não encontrada.</div>
        <%
                // Se o atendimento da consulta já foi encerrado, ela não pode ser editada.
                } else if ("ENCERRADO".equals(cons.getStatusAtendimento())) {
        %>
            <div class="mensagem mensagem-erro">O atendimento desta consulta já foi encerrado: ela não pode ser alterada.</div>
        <%
                // A consulta existe e o atendimento está aberto.
                } else {
        %>
            <form method="post" action="consultas_alt.jsp" class="formulario">
                <input type="hidden" name="id_consulta" value="<%= cons.getIdConsulta() %>">

                <%-- Resumo fixo no topo: número da consulta, nome do paciente e número do atendimento --%>
                <p class="formulario-nota">
                    Consulta nº <b><%= cons.getIdConsulta() %></b> ·
                    Paciente: <b><%= cons.getNomePaciente() %></b> ·
                    Atendimento nº <b><%= cons.getAtendimentoId() %></b>
                </p>

                <div class="grupo grupo-cheio">
                    <label for="sintomas">Sintomas</label>
                    <textarea id="sintomas" name="sintomas" class="campo" rows="3"><%= cons.getSintomas() == null ? "" : cons.getSintomas() %></textarea>
                </div>

                <div class="grupo">
                    <label for="retorno">Data de retorno</label>
                    <input type="date" id="retorno" name="retorno" class="campo"
                           value="<%= cons.getRetorno() == null ? "" : new SimpleDateFormat("yyyy-MM-dd").format(cons.getRetorno()) %>">
                </div>

                <div class="grupo">
                    <label for="profissional">Profissional</label>
                    <input type="text" id="profissional" name="profissional" class="campo" maxlength="100"
                           value="<%= cons.getProfissional() == null ? "" : cons.getProfissional() %>">
                </div>

                <div class="acoes">
                    <input type="submit" value="Salvar alterações" class="botao botao-primario">
                    <input type="reset" value="Desfazer" class="botao botao-secundario">
                </div>
            </form>
        <%
                }

            // Catch = se algo lançar exceção dentro do try: por exemplo, ID vazio ou falha de banco.
            } catch (Exception ex) {
        %>
            <div class="mensagem mensagem-erro">Erro: <%= ex.getMessage() %></div>
        <%
            }
        %>
            <div class="menu-voltar">
                <a href="index.html">← Voltar à pesquisa</a>
            </div>
        </div>
    </body>
</html>