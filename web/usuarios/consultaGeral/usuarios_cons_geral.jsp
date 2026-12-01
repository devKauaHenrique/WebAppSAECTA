<%-- 
    Document   : usuarios_cad
    Created on : 30 de nov. de 2026, 16:24:56
    Author     : Kauã Henrique
--%>

<%@page import="java.text.SimpleDateFormat"%>
<%@page import="java.util.List"%>
<%@page import="java.util.ArrayList"%>
<%@page import="model.Usuarios"%>
<%@page import="model.DAO.UsuariosDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link href="../../styles/style.css" rel="stylesheet">
        <title>SAE-CTA - Listar Usuários</title>
    </head>
    <body>
        <h2>Controle de Usuários (CRTL) - Consulta Geral (Lista / Linhas)</h2>
        <%
            request.setCharacterEncoding("UTF-8"); //Encoding "UTF-8"

            List<Usuarios> lista = new ArrayList<>();

            //Consultar geral
            UsuariosDAO userDAO = new UsuariosDAO();

            // Instância obj.
            lista = userDAO.consultaGeral();

            // Formato da data de cadastro
            SimpleDateFormat fmt = new SimpleDateFormat("dd/MM/yyyy");
        %>
        <table border="1">
            <tr>
                <th>Id.</th>
                <th>Nome</th>
                <th>CPF</th>
                <th>E-mail</th>
                <th>Telefone</th>
                <th>Login</th>
                <th>Cargo</th>
                <th>Status</th>
                <th>Cadastro</th>
            </tr>
        <%
            // lista é null se o banco deu erro (ver Output do NetBeans)
            if (lista != null) {
                for (int i = 0; i <= lista.size() - 1; i++) {
        %>
            <tr>
                <td><%= lista.get(i).getIdUsuario() %></td>
                <td><%= lista.get(i).getNome() %></td>
                <td><%= lista.get(i).getCpf() == null ? "" : lista.get(i).getCpf() %></td>
                <td><%= lista.get(i).getEmail() == null ? "" : lista.get(i).getEmail() %></td>
                <td><%= lista.get(i).getTelefone() == null ? "" : lista.get(i).getTelefone() %></td>
                <td><%= lista.get(i).getLogin() %></td>
                <td><%= lista.get(i).getCargo() %></td>
                <td><%= lista.get(i).getStatus() %></td>
                <td><%= fmt.format(lista.get(i).getDataCadastro()) %></td>
            </tr>
        <%
                }
            }
        %>
        </table>

        <p> <a href="../index.html">Menu de Usuários</a> </p>
    </body>
</html>
