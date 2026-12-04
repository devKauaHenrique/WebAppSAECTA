<%-- 
    Document   : usuarios_cons_id.jsp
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
        <title>SAE-CTA - Alterar Atendimentos</title>
    </head>
    <body>
        <div class="container medio">
            <h2>Alterar Atendimento</h2>

        <%
            try {
                int id = Integer.parseInt(request.getParameter("id_atendimento"));
                Atendimentos atend = new AtendimentosDAO().consultarId(id);

                if (atend == null || atend.getIdAtendimento() == 0) {
        %>
            <div class="mensagem mensagem-erro">Atendimento não encontrado.</div>
        <%
                } else if ("ENCERRADO".equals(atend.getStatus())) {
        %>
            <div class="mensagem mensagem-erro">Este atendimento já foi encerrado e não pode ser alterado.</div>
        <%
                } else {
        %>
            <form method="post" action="atendimentos_alt.jsp" class="formulario">
                <input type="hidden" name="id_atendimento" value="<%= atend.getIdAtendimento() %>">

                <p class="formulario-nota">
                    Atendimento nº <b><%= atend.getIdAtendimento() %></b> ·
                    Paciente: <b><%= atend.getNomePaciente() %></b>
                </p>

                <div class="grupo">
                    <label for="tipo_atendimento">Tipo de atendimento</label>
                    <select id="tipo_atendimento" name="tipo_atendimento" class="campo">
                        <option value="Consulta médica" <%= "Consulta médica".equals(atend.getTipoAtendimento()) ? "selected" : "" %>>Consulta médica</option>
                        <option value="Testagem rápida" <%= "Testagem rápida".equals(atend.getTipoAtendimento()) ? "selected" : "" %>>Testagem rápida</option>
                        <option value="Aconselhamento" <%= "Aconselhamento".equals(atend.getTipoAtendimento()) ? "selected" : "" %>>Aconselhamento</option>
                        <option value="Retirada de resultado" <%= "Retirada de resultado".equals(atend.getTipoAtendimento()) ? "selected" : "" %>>Retirada de resultado</option>
                        <option value="Retorno" <%= "Retorno".equals(atend.getTipoAtendimento()) ? "selected" : "" %>>Retorno</option>
                    </select>
                </div>

                <div class="grupo">
                    <label for="prioridade">Prioridade</label>
                    <select id="prioridade" name="prioridade" class="campo">
                        <option value="BAIXA" <%= "BAIXA".equals(atend.getPrioridade()) ? "selected" : "" %>>Baixa</option>
                        <option value="MEDIA" <%= "MEDIA".equals(atend.getPrioridade()) ? "selected" : "" %>>Média</option>
                        <option value="ALTA" <%= "ALTA".equals(atend.getPrioridade()) ? "selected" : "" %>>Alta</option>
                    </select>
                </div>

                <div class="grupo grupo-cheio">
                    <label for="motivo">Motivo</label>
                    <textarea id="motivo" name="motivo" class="campo" rows="3"><%= atend.getMotivo() == null ? "" : atend.getMotivo() %></textarea>
                </div>

                <div class="grupo grupo-cheio">
                    <label for="observacao">Observação</label>
                    <textarea id="observacao" name="observacao" class="campo" rows="3"><%= atend.getObservacao() == null ? "" : atend.getObservacao() %></textarea>
                </div>

                <div class="acoes">
                    <input type="submit" value="Salvar alterações" class="botao botao-primario">
                    <input type="reset" value="Desfazer" class="botao botao-secundario">
                </div>
            </form>
        <%
                }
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