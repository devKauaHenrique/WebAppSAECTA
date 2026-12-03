<%-- 
    Document   : index.jsp
    Created on : 03 de dez. de 2026, 19:34:35
    Author     : Raquel Telles
--%>

<%@page import="java.util.List"%>
<%@page import="model.Usuarios"%>
<%@page import="model.Pacientes"%>
<%@page import="model.DAO.PacientesDAO"%>
<%@page import="model.DAO.UsuariosDAO"%>
<%@page import="model.Atendimentos"%>
<%@page import="model.DAO.AtendimentosDAO"%>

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
            // Quem está logado será o responsável pelo atendimento
            Usuarios logado = (Usuarios) session.getAttribute("usuarioLogado");

            // Pacientes para o <select>
            List<Pacientes> pacientes = new PacientesDAO().consultaGeral();

            if (logado == null) {
        %>
            <div class="mensagem mensagem-erro">Faça login antes de abrir um atendimento.</div>
            <div class="acoes"><a href="../../index.jsp" class="botao botao-secundario">Ir para o login</a></div>
        <%
            } else if (pacientes == null || pacientes.isEmpty()) {
        %>
            <div class="mensagem mensagem-erro">Cadastre ao menos um paciente antes de abrir um atendimento.</div>
        <%
            } else {
        %>
            <form method="post" action="atendimentos_cad.jsp" class="formulario">

                <div class="grupo grupo-cheio">
                    <label for="paciente_id">Paciente <span class="obrigatorio">*</span></label>
                    <select id="paciente_id" name="paciente_id" class="campo" required>
                        <option value="">Selecione...</option>
                        <% for (int i = 0; i <= pacientes.size() - 1; i++) { %>
                            <option value="<%= pacientes.get(i).getIdPaciente() %>">
                                <%= pacientes.get(i).getNome() %>
                            </option>
                        <% } %>
                    </select>
                </div>

                <div class="grupo">
                    <label for="tipo_atendimento">Tipo de atendimento</label>
                    <select id="tipo_atendimento" name="tipo_atendimento" class="campo">
                        <option value="Consulta médica">Consulta médica</option>
                        <option value="Testagem rápida">Testagem rápida</option>
                        <option value="Aconselhamento">Aconselhamento</option>
                        <option value="Retirada de resultado">Retirada de resultado</option>
                        <option value="Retorno">Retorno</option>
                    </select>
                </div>

                <div class="grupo">
                    <label for="prioridade">Prioridade</label>
                    <select id="prioridade" name="prioridade" class="campo">
                        <option value="BAIXA">Baixa</option>
                        <option value="MEDIA" selected>Média</option>
                        <option value="ALTA">Alta</option>
                    </select>
                </div>

                <div class="grupo grupo-cheio">
                    <label for="motivo">Motivo</label>
                    <textarea id="motivo" name="motivo" class="campo" rows="3"></textarea>
                </div>

                <div class="grupo grupo-cheio">
                    <label for="observacao">Observação</label>
                    <textarea id="observacao" name="observacao" class="campo" rows="3"></textarea>
                </div>

                <p class="formulario-nota">
                    Responsável pelo atendimento: <b><%= logado.getNome() %></b>
                </p>

                <div class="acoes">
                    <input type="submit" value="Abrir atendimento" class="botao botao-primario">
                    <input type="reset" value="Limpar" class="botao botao-secundario">
                </div>
            </form>
        <%
            }
        %>
            <div class="menu-voltar">
                <a href="../index.html">← Voltar ao menu</a>
            </div>
        </div>
    </body>
</html>
