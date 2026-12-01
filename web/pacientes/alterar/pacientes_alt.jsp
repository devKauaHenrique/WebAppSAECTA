<%-- 
    Document   : usuarios_cad
    Created on : 30 de nov. de 2026, 16:24:56
    Author     : Kauã Henrique
--%>

<%@page import="model.Pacientes"%>
<%@page import="model.DAO.PacientesDAO"%>
<%@page import="java.util.Date"%>
<%@page import="java.text.SimpleDateFormat"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link href="../../styles/style.css" rel="stylesheet">
        <title>SAE-CTA - Alterar Pacientes</title>
    </head>
    <body>
        <h2>Controle de Pacientes (CRTL) - ALTERAR</h2>
        
        <%
        request.setCharacterEncoding("UTF-8");
        
        // CPF vazio vira NULL
        String cpf = request.getParameter("cpf");
        if (cpf != null && cpf.trim().isEmpty()) {
            cpf = null;
        }

        // ID do paciente
        int id = Integer.parseInt(request.getParameter("id_paciente"));
        
        // Data de nascimento (yyyy-MM-dd vem do input type="date")
        Date dataNascimento = null;
        String data = request.getParameter("dataNascimento");
        if (data != null && !data.isEmpty()) {
            try {
                dataNascimento = new SimpleDateFormat("yyyy-MM-dd").parse(data);
            } catch (Exception e) {
                System.out.println("Erro na data: " + e);
            }
        }

        // Cria o objeto
        Pacientes pac = new Pacientes(
                id,
                request.getParameter("nome"),
                request.getParameter("nomeSocial"),
                cpf,
                dataNascimento,
                request.getParameter("sexo"),
                request.getParameter("telefone"),
                request.getParameter("email"),
                request.getParameter("endereco"),
                request.getParameter("cidade")
        );

        PacientesDAO pacDAO = new PacientesDAO();

        if (pacDAO.alterar(pac)) {
            out.println("<br><b>Paciente alterado com sucesso!</b>");
        } else {
            out.println("<br><b>Erro ao alterar o paciente.</b>");
        }

        // Exibe os dados alterados
        SimpleDateFormat fmtData = new SimpleDateFormat("dd/MM/yyyy");
        
        out.println("<br><br><b>ID.................:</b> " + pac.getIdPaciente());
        out.println("<br><b>Nome..............:</b> " + pac.getNome());
        out.println("<br><b>Nome Social.......:</b> " + (pac.getNomeSocial() == null ? "" : pac.getNomeSocial()));
        out.println("<br><b>CPF...............:</b> " + (pac.getCpf() == null ? "" : pac.getCpf()));
        out.println("<br><b>Data de Nascimento:</b> " + (pac.getDataNascimento() == null ? "" : fmtData.format(pac.getDataNascimento())));
        out.println("<br><b>Sexo..............:</b> " + pac.getSexo());
        out.println("<br><b>Telefone..........:</b> " + pac.getTelefone());
        out.println("<br><b>E-mail............:</b> " + pac.getEmail());
        out.println("<br><b>Endereço..........:</b> " + pac.getEndereco());
        out.println("<br><b>Cidade............:</b> " + pac.getCidade());
    %>

    <p>
        <a href="index.html">Alterar outro paciente</a> |
        <a href="../index.html">Menu de Pacientes</a>
    </p>

    </body>
</html>
