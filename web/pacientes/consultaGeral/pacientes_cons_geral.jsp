<%-- 
    Document   : usuarios_cad
    Created on : 30 de nov. de 2026, 16:24:56
    Author     : Kauã Henrique
--%>

<%@page import="java.util.List"%>
<%@page import="java.util.ArrayList"%>
<%@page import="java.util.Date"%>
<%@page import="java.text.SimpleDateFormat"%>
<%@page import="model.Pacientes"%>
<%@page import="model.DAO.PacientesDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link href="../../styles/style.css" rel="stylesheet">
        <title>SAE-CTA - Listar Pacientes</title>
    </head>
    <body>
        <h2>Controle de Pacientes (CRTL) - Consulta Geral (Lista / Linhas)</h2>
        <%
            request.setCharacterEncoding("UTF-8"); //Encoding "UTF-8"

            List<Pacientes> lista = new ArrayList<>();

            //Consultar geral
            PacientesDAO pacDAO = new PacientesDAO();

            // Instância obj.
            lista = pacDAO.consultaGeral();

            // Formatos de data
            SimpleDateFormat fmtData     = new SimpleDateFormat("dd/MM/yyyy");
            SimpleDateFormat fmtDataHora = new SimpleDateFormat("dd/MM/yyyy HH:mm:ss");
        %>
        <table border="1">
            <tr>
                <th>Id.</th>
                <th>Nome</th>
                <th>Nome Social</th>
                <th>CPF</th>
                <th>Data de Nascimento</th>
                <th>Sexo</th>
                <th>Telefone</th>
                <th>E-mail</th>
                <th>Endereço</th>
                <th>Cidade</th>
                <th>Data do Cadastro</th>
            </tr>
        <%
            // lista é null se o banco deu erro (ver Output do NetBeans)
            if (lista != null) {
                for (int i = 0; i <= lista.size() - 1; i++) {
        %>
            <tr>
                <td><%= lista.get(i).getIdPaciente() %></td>
                <td><%= lista.get(i).getNome() %></td>
                <td><%= lista.get(i).getNomeSocial() == null ? "" : lista.get(i).getNomeSocial() %></td>
                <td><%= lista.get(i).getCpf() == null ? "" : lista.get(i).getCpf() %></td>
                <td><%= lista.get(i).getDataNascimento() == null ? "" : fmtData.format(lista.get(i).getDataNascimento()) %></td>
                <td><%= lista.get(i).getSexo() == null ? "" : lista.get(i).getSexo() %></td>
                <td><%= lista.get(i).getTelefone() == null ? "" : lista.get(i).getTelefone() %></td>
                <td><%= lista.get(i).getEmail() == null ? "" : lista.get(i).getEmail() %></td>
                <td><%= lista.get(i).getEndereco() == null ? "" : lista.get(i).getEndereco() %></td>
                <td><%= lista.get(i).getCidade() == null ? "" : lista.get(i).getCidade() %></td>
                <td><%= lista.get(i).getDataCadastro() == null ? "" : fmtDataHora.format(lista.get(i).getDataCadastro()) %></td>
            </tr>
        <%
                }
            }
        %>
        </table>

        <p> <a href="../index.html">Menu de Pacientes</a> </p>
    </body>
</html>
