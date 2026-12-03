<%-- 
    Document   : usuarios_cons_geral.jsp
    Created on : 30 de nov. de 2026, 15:20:05
    Author     : Kauã Henrique
--%>

<%@page import="java.text.SimpleDateFormat"%>
<%@page import="java.util.List"%>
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
            <h2>Atendimentos cadastrados</h2>
        <%
            
            request.setCharacterEncoding("UTF-8"); //Encoding "UTF-8"

            List<Atendimentos> lista = new AtendimentosDAO().consultaGeral();
            SimpleDateFormat fmt = new SimpleDateFormat("dd/MM/yyyy HH:mm");
        %>
        <table>
            <tr>
                <th>Id.</th>
                <th>Data/Hora</th>
                <th>Paciente</th>
                <th>Atendente</th>
                <th>Tipo</th>
                <th>Prioridade</th>
                <th>Status</th>
                <th>Encerramento</th>
            </tr>
        <%
            // lista é null se o banco deu erro (ver Output do NetBeans)
            if (lista != null) {
                for (int i = 0; i <= lista.size() - 1; i++) {
        %>
            <tr>
                <td><%= lista.get(i).getIdAtendimento() %></td>
                <td><%= fmt.format(lista.get(i).getDataAtendimento()) %></td>
                <td><%= lista.get(i).getNomePaciente() %></td>
                <td><%= lista.get(i).getNomeUsuario() %></td>
                <td><%= lista.get(i).getTipoAtendimento() == null ? "" : lista.get(i).getTipoAtendimento() %></td>
                <td><%= lista.get(i).getPrioridade() %></td>
                <td><%= lista.get(i).getStatus() %></td>
                <td><%= lista.get(i).getDataEncerramento() == null ? "-" : fmt.format(lista.get(i).getDataEncerramento()) %></td>
            </tr>
        <%
                }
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