<%-- 
    Document   : index.html
    Created on : 05 de dez. de 2026, 10:26:12
    Author     : Pedro Paulo
--%>

<%@page import="java.util.List"%>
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
        <title>SAE-CTA - Consultar Exames</title>
    </head>
    <body>
        <div class="container largo">
            <h2>Exames</h2>
        <%
            request.setCharacterEncoding("UTF-8");

            // Filtro por status (?status=COLETADO). Vazio = todos
            String filtro = request.getParameter("status");
            if (filtro == null) {
                filtro = "";
            }

            // Consultar geral
            ExamesDAO exameDAO = new ExamesDAO();
            List<Exames> lista = exameDAO.consultaGeral(filtro);

            // Formatos de data
            SimpleDateFormat fmtData = new SimpleDateFormat("dd/MM/yyyy");
        %>
            <div class="acoes">
                <a href="exames_cons_geral.jsp" class="botao <%= filtro.isEmpty() ? "botao-primario" : "botao-secundario" %>">Todos</a>
                <a href="exames_cons_geral.jsp?status=SOLICITADO" class="botao <%= "SOLICITADO".equals(filtro) ? "botao-primario" : "botao-secundario" %>">Solicitados</a>
                <a href="exames_cons_geral.jsp?status=COLETADO" class="botao <%= "COLETADO".equals(filtro) ? "botao-primario" : "botao-secundario" %>">Coletados</a>
                <a href="exames_cons_geral.jsp?status=CONCLUIDO" class="botao <%= "CONCLUIDO".equals(filtro) ? "botao-primario" : "botao-secundario" %>">Concluídos</a>
                <a href="exames_cons_geral.jsp?status=CANCELADO" class="botao <%= "CANCELADO".equals(filtro) ? "botao-primario" : "botao-secundario" %>">Cancelados</a>
            </div>
        <%
            // lista é null se o banco deu erro (ver Output do NetBeans)
            if (lista == null) {
        %>
            <div class="mensagem mensagem-erro">
                Não foi possível carregar os exames. Verifique a conexão com o banco de dados.
            </div>
        <%
            } else if (lista.isEmpty()) {
        %>
            <div class="mensagem mensagem-aviso">Nenhum exame encontrado.</div>
            <div class="acoes">
                <a href="../cadastrar/index.jsp" class="botao botao-primario">Solicitar um exame</a>
            </div>
        <%
            } else {
        %>
            <div class="barra-lista">
                <span class="contagem">
                    <b><%= lista.size() %></b> <%= lista.size() == 1 ? "exame" : "exames" %>
                </span>
                <a href="../cadastrar/index.jsp" class="botao botao-primario">+ Solicitar exame</a>
            </div>

            <div class="tabela-rolagem">
                <table>
                    <tr>
                        <th>Id.</th>
                        <th>Solicitação</th>
                        <th>Paciente</th>
                        <th>Exame</th>
                        <th>Status</th>
                        <th>Resultado</th>
                        <th>Solicitante</th>
                        <th>Ações</th>
                    </tr>
                    <%
                        for (Exames e : lista) {
                            // Resultado resumido (no máximo 50 caracteres na tabela)
                            String resumo = e.getResultado();
                            if (resumo != null && resumo.length() > 50) {
                                resumo = resumo.substring(0, 50) + "...";
                            }
                    %>
                    <tr>
                        <td class="col-id"><%= e.getIdExame() %></td>

                        <td>
                            <span class="linha-principal"><%= e.getDataSolicitacao() == null ? "—" : fmtData.format(e.getDataSolicitacao()) %></span>
                        </td>

                        <td>
                            <span class="linha-principal"><%= e.getNomePaciente() == null ? "—" : e.getNomePaciente() %></span>
                            <span class="linha-secundaria">Atendimento nº <%= e.getAtendimentoId() %></span>
                        </td>

                        <td>
                            <span class="linha-principal"><%= e.getTipoExame() == null ? "—" : e.getTipoExame() %></span>
                            <span class="linha-secundaria"><%= e.getLaboratorio() == null || e.getLaboratorio().isEmpty() ? "—" : e.getLaboratorio() %></span>
                        </td>

                        <td><span class="linha-principal"><%= e.getStatus() %></span></td>

                        <td>
                            <% if (resumo == null || resumo.isEmpty()) { %>
                                —
                            <% } else { %>
                                <span class="linha-principal"><%= resumo %></span>
                                <span class="linha-secundaria"><%= e.getDataResultado() == null ? "" : fmtData.format(e.getDataResultado()) %></span>
                            <% } %>
                        </td>

                        <td><%= e.getProfissionalSolicitante() == null || e.getProfissionalSolicitante().isEmpty() ? "—" : e.getProfissionalSolicitante() %></td>

                        <td>
                            <% if ("SOLICITADO".equals(e.getStatus()) || "COLETADO".equals(e.getStatus())) { %>
                                <a href="../resultado/exames_cons_id_res.jsp?id_exame=<%= e.getIdExame() %>" class="link-acao">Registrar resultado</a>
                            <% } else { %>
                                —
                            <% } %>
                        </td>
                    </tr>
                    <%
                        }
                    %>
                </table>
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
