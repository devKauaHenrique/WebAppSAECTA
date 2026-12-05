<%-- 
    Document   : index.html
    Created on : 05 de dez. de 2026, 10:54:32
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
            request.setCharacterEncoding("UTF-8");

            try {
                int id = Integer.parseInt(request.getParameter("id_exame"));
                Exames exame = new ExamesDAO().consultarId(id);

                // Data de hoje (valor inicial do campo de data)
                String hoje = new SimpleDateFormat("yyyy-MM-dd").format(new java.util.Date());

                if (exame == null || exame.getIdExame() == 0) {
        %>
            <div class="mensagem mensagem-erro">Exame não encontrado.</div>
            <div class="acoes">
                <a href="index.html" class="botao botao-primario">Pesquisar novamente</a>
            </div>
        <%
                } else if ("CONCLUIDO".equals(exame.getStatus()) || "CANCELADO".equals(exame.getStatus())) {
        %>
            <div class="mensagem mensagem-erro">
                Este exame está <b><%= exame.getStatus() %></b> e não aceita mais resultado.
            </div>
            <div class="acoes">
                <a href="index.html" class="botao botao-primario">Pesquisar novamente</a>
            </div>
        <%
                } else {
        %>
            <form method="post" action="exames_res.jsp" class="formulario">
                <!-- ID escondido para o UPDATE -->
                <input type="hidden" name="id_exame" value="<%= exame.getIdExame() %>">

                <p class="formulario-nota">
                    Exame nº <b><%= exame.getIdExame() %></b> ·
                    Paciente: <b><%= exame.getNomePaciente() %></b> ·
                    <b><%= exame.getTipoExame() %></b> ·
                    Status atual: <b><%= exame.getStatus() %></b>
                </p>

                <div class="grupo">
                    <label for="data_resultado">Data do resultado</label>
                    <input type="date" id="data_resultado" name="data_resultado" class="campo" value="<%= hoje %>">
                </div>

                <div class="grupo">
                    <label for="laboratorio">Laboratório</label>
                    <input type="text" id="laboratorio" name="laboratorio" class="campo" maxlength="100"
                           value="<%= exame.getLaboratorio() == null ? "" : exame.getLaboratorio() %>">
                </div>

                <div class="grupo grupo-cheio">
                    <label for="resultado">Resultado <span class="obrigatorio">*</span></label>
                    <textarea id="resultado" name="resultado" class="campo" rows="4" required></textarea>
                </div>

                <div class="grupo grupo-cheio">
                    <label for="observacoes">Observações</label>
                    <textarea id="observacoes" name="observacoes" class="campo" rows="2"><%= exame.getObservacoes() == null ? "" : exame.getObservacoes() %></textarea>
                </div>

                <p class="formulario-nota"><span class="obrigatorio">*</span> Campo obrigatório. Ao salvar, o exame passa para CONCLUIDO.</p>

                <div class="acoes">
                    <input type="submit" value="Salvar resultado" class="botao botao-primario">
                    <input type="reset" value="Desfazer" class="botao botao-secundario">
                </div>
            </form>
        <%
                }
            } catch (Exception ex) {
        %>
            <div class="mensagem mensagem-erro">Erro: <%= ex.getMessage() %></div>
            <div class="acoes">
                <a href="index.html" class="botao botao-primario">Voltar</a>
            </div>
        <%
            }
        %>
            <div class="menu-voltar">
                <a href="../index.html">← Voltar ao menu</a>
            </div>
        </div>
    </body>
</html>