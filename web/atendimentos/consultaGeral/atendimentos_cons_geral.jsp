<%-- 
    Document   : atendimentos_cons_geral.jsp
    Created on : 03 de dez. de 2026, 19:30:12
    Author     : Raquel Telles

    Lista todos os atendimentos cadastrados em uma tabela. Cada linha tem um link
    "Editar" que leva ao formulário de alteração.
--%>

<%-- Imports usados nesta página --%>
<%@page import="java.util.List"%>
<%@page import="java.text.SimpleDateFormat"%>
<%@page import="model.Atendimentos"%>
<%@page import="model.DAO.AtendimentosDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <link href="../../styles/style.css" rel="stylesheet">
        <title>SAE-CTA - Listar Atendimentos</title>
    </head>
    <body>
        <div class="container largo">
            <h2>Atendimentos abertos</h2>
        <%
            request.setCharacterEncoding("UTF-8");
            
            // O método consultaGeral() faz o SELECT e devolve a lista de atendimentos.
            AtendimentosDAO atendDAO = new AtendimentosDAO();
            List<Atendimentos> lista = atendDAO.consultaGeral();

            // Formatos de data
            SimpleDateFormat fmtData = new SimpleDateFormat("dd/MM/yyyy");
            SimpleDateFormat fmtHora = new SimpleDateFormat("HH:mm");
            
            // lista é null se o banco deu erro
            if (lista == null) {
        %>
            <div class="mensagem mensagem-erro">
                Não foi possível carregar os atendimentos. Verifique a conexão com o banco de dados.
            </div>
        <%
            // a consulta funcionou, mas não há nenhum atendimento.
            } else if (lista.isEmpty()) {
        %>
            <div class="vazio">
                <p>Nenhum atendimento aberto ainda.</p>
                <a href="../cadastrar/index.html" class="botao botao-primario">Abrir o primeiro atendimento</a>
            </div>
        <%
            // há atendimentos para mostrar.
            } else {
        %>
        
        <%
            // Percorre a lista e conta os atendimentos com status ABERTO.
            int abertos = 0;
            if (lista != null) {
                for (int i = 0; i <= lista.size() - 1; i++) {
                    if ("ABERTO".equals(lista.get(i).getStatus())) {
                        abertos++;
                    }
                }
            }
        %>
            <div class="barra-lista">
                <span class="contagem">
                    <b><%= abertos %></b> <%= abertos == 1 ? "atendimento aberto" : "atendimentos abertos" %>
                </span>
                <a href="../cadastrar/index.jsp" class="botao botao-primario">+ Novo atendimento</a>
            </div>

            <div class="tabela-rolagem">
                <table>
                    <tr>
                        <th>Id.</th>
                        <th>Data/Hora</th>
                        <th>Paciente</th>
                        <th>Responsável</th>
                        <th>Tipo/Prioridade</th>
                        <th>Status</th>
                        <th>Encerramento</th>
                        <th>Ações</th>
                    </tr>
                    <%
                        // Repete o bloco abaixo uma vez para cada atendimento da lista.
                        for(Atendimentos atend : lista){
                    %>
                    <tr>
                        <td class="col-id"><%= atend.getIdAtendimento() %></td>
                        <td class="nowrap">
                            <% if (atend.getDataAtendimento()!= null) { %>
                                <span class="linha-principal"><%= fmtData.format(atend.getDataAtendimento()) %></span>
                                <span class="linha-secundaria"><%= fmtHora.format(atend.getDataAtendimento()) %></span>
                            <% } %>
                        </td>
                        <td class="nowrap">
                            <span class="linha-principal"><%= atend.getNomePaciente() == null ? "—" : atend.getNomePaciente() %></span>
                        </td>
                        <td>
                            <span class="linha-principal"><%= atend.getNomeUsuario() == null ? "—" : atend.getNomeUsuario() %></span>
                        </td>
                        <td>
                            <span class="linha-principal"><%= atend.getTipoAtendimento() == null ? "—" : atend.getTipoAtendimento() %></span>
                            <span class="linha-secundaria"><%= atend.getPrioridade() == null ? "—" : atend.getPrioridade() %></span>
                        </td>
                        <td>
                            <span class="linha-principal"><%= atend.getStatus()== null ? "—" : atend.getStatus() %></span>
                        </td>
                        <td class="nowrap">
                            <% if (atend.getDataEncerramento()!= null) { %>
                                <span class="linha-principal"><%= fmtData.format(atend.getDataEncerramento()) %></span>
                                <span class="linha-secundaria"><%= fmtHora.format(atend.getDataEncerramento()) %></span>
                            <% } %>
                        </td>
                        <td class="nowrap">
                            <a href="../alterar/atendimentos_cons_id.jsp?id_atendimento=<%= atend.getIdAtendimento() %>" class="link-acao">Editar</a>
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