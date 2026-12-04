<%-- 
    Document   : pacientes_alt.jsp
    Created on : 30 de nov. de 2026, 15:20:05
    Author     : Kauê Lauredo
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
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <link href="../../styles/style.css" rel="stylesheet">
        <title>SAE-CTA - Alterar Paciente</title>
    </head>
    <body>
        <div class="container medio">
            <h2>Alterar Paciente</h2>

        <%
        request.setCharacterEncoding("UTF-8");

        // CPF vazio vira NULL
        String cpf = request.getParameter("cpf");
        if (cpf != null && cpf.trim().isEmpty()) {
            cpf = null;
        }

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
        boolean alterou = pacDAO.alterar(pac);

        SimpleDateFormat fmtData = new SimpleDateFormat("dd/MM/yyyy");

        if (alterou) {
        %>
            <div class="mensagem mensagem-sucesso">Paciente alterado com sucesso!</div>
        <%
        } else {
        %>
            <div class="mensagem mensagem-erro">Erro ao alterar o paciente. Confira os dados e tente novamente.</div>
        <%
        }
        %>

            <dl class="dados">
                <dt>ID</dt>
                <dd><%= pac.getIdPaciente() %></dd>

                <dt>Nome</dt>
                <dd><%= pac.getNome() %></dd>

                <dt>Nome social</dt>
                <dd><%= pac.getNomeSocial() == null ? "—" : pac.getNomeSocial() %></dd>

                <dt>CPF</dt>
                <dd><%= pac.getCpf() == null ? "—" : pac.getCpf() %></dd>

                <dt>Nascimento</dt>
                <dd><%= pac.getDataNascimento() == null ? "—" : fmtData.format(pac.getDataNascimento()) %></dd>

                <dt>Sexo</dt>
                <dd><%= pac.getSexo() %></dd>

                <dt>Telefone</dt>
                <dd><%= pac.getTelefone() == null ? "—" : pac.getTelefone() %></dd>

                <dt>E-mail</dt>
                <dd><%= pac.getEmail() == null ? "—" : pac.getEmail() %></dd>

                <dt>Endereço</dt>
                <dd><%= pac.getEndereco() == null ? "—" : pac.getEndereco() %></dd>

                <dt>Cidade</dt>
                <dd><%= pac.getCidade() == null ? "—" : pac.getCidade() %></dd>
            </dl>

            <div class="acoes">
                <a href="index.html" class="botao botao-primario">Alterar outro paciente</a>
                <a href="../index.html" class="botao botao-secundario">Menu de Pacientes</a>
            </div>
        </div>
    </body>
</html>