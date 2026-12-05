<%-- 
    Document   : consultas_cons_geral.jsp
    Created on : 04 de dez. de 2026, 23:30:17
    Author     : Abner Ferreira

    Lista todas as consultas registradas em uma tabela.
    O ConsultasDAO faz a consulta já juntando as tabelas de atendimentos e
    pacientes.
--%>

<%-- Imports usados nesta página --%>
<%@page import="java.text.SimpleDateFormat"%>
<%@page import="java.util.List"%>
<%@page import="model.Consultas"%>
<%@page import="model.DAO.ConsultasDAO"%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <link href="../../styles/style.css" rel="stylesheet">
        <title>SAE-CTA - Listar Consultas</title>
    </head>
    <body>
        <div class="container largo">
            <h2>Consultas abertas</h2>
        <%
            request.setCharacterEncoding("UTF-8");

            // O método consultaGeral() faz o SELECT e devolve a lista de consultas.
            List<Consultas> lista = new ConsultasDAO().consultaGeral();

            // Formatos de data
            SimpleDateFormat fmtData = new SimpleDateFormat("dd/MM/yyyy");
            SimpleDateFormat fmtHora = new SimpleDateFormat("HH:mm");

            // lista é null se o banco deu erro
            if (lista == null) {
        %>
            <div class="mensagem mensagem-erro">Não foi possível carregar as consultas. Verifique a conexão com o banco de dados.</div>
        <%
            // a consulta funcionou, mas não há nenhuma consulta.
            } else if (lista.isEmpty()) {
        %>
            <p>Nenhuma consulta registrada ainda.</p>
            <a href="../cadastrar/index.jsp" class="botao botao-primario">Registrar a primeira consulta</a>
        <%
            // há consultas para mostrar.
            } else {
        %>
            <div class="barra-lista">
                <span class="contagem"><b><%= lista.size() %></b> <%= lista.size() == 1 ? "consulta" : "consultas" %></span>
                <a href="../cadastrar/index.jsp" class="botao botao-primario">+ Nova consulta</a>
            </div>
                
            <div class="tabela-rolagem">
                <table>
                    <tr>
                        <th>Id.</th>
                        <th>Data/Hora</th>
                        <th>Paciente</th>
                        <th>Atendimento</th>
                        <th>Diagnóstico</th>
                        <th>Profissional</th>
                        <th>Retorno</th>
                        <th>Ações</th>
                    </tr>
                    <%-- Repete o bloco abaixo uma vez para cada consulta da lista (c é a consulta da vez) --%>
                    <% for (Consultas c : lista) { %>
                    <tr>
                        <%-- Número da consulta --%>
                        <td class="col-id"><%= c.getIdConsulta() %></td>

                        <%-- Data e hora da consulta--%>
                        <td>
                            <span class="linha-principal"><%= fmtData.format(c.getDataConsulta()) %></span>
                            <span class="linha-secundaria"><%= fmtHora.format(c.getDataConsulta()) %></span>
                        </td>

                        <%-- Nome do paciente (vem da junção com a tabela de pacientes) --%>
                        <td><span class="linha-principal"><%= c.getNomePaciente() %></span></td>

                        <%-- Número do atendimento em destaque e abaixo o tipo --%>
                        <td>
                            <span class="linha-principal">Nº <%= c.getAtendimentoId() %></span>
                            <span class="linha-secundaria"><%= c.getTipoAtendimento() == null ? "—" : c.getTipoAtendimento() %></span>
                        </td>

                        <td><%= c.getDiagnostico() == null || c.getDiagnostico().isEmpty() ? "—" : c.getDiagnostico() %></td>
                        <td><%= c.getProfissional() == null || c.getProfissional().isEmpty() ? "—" : c.getProfissional() %></td>

                        <%-- Data de retorno no formato de data --%>
                        <td><%= c.getRetorno() == null ? "—" : fmtData.format(c.getRetorno()) %></td>

                        <td>
                            <a href="../alterar/consultas_cons_id.jsp?id_consulta=<%= c.getIdConsulta() %>" class="link-acao">Editar</a>
                        </td>
                    </tr>
                    <% } %>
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