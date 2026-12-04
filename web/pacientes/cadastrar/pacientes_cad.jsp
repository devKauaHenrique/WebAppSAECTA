<%-- 
    Document   : pacientes_cad.jsp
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
        <title>SAE-CTA - Cadastrar Paciente</title>
    </head>
    <body>
        <div class="container medio">
            <h2>Cadastrar Paciente</h2>

        <%
            request.setCharacterEncoding("UTF-8");

            // CPF vazio vira NULL
            String cpf = request.getParameter("cpf");
            if (cpf != null && cpf.trim().isEmpty()) {
                cpf = null;
            }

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

            // Instância objeto
            Pacientes pac = new Pacientes(
                    0,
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

            // SALVAR - GRAVAR
            PacientesDAO pacDAO = new PacientesDAO();
            boolean cadastrou = false;
            String erro = null;

            try {
                cadastrou = pacDAO.cadastrar(pac);
                if (!cadastrou) {
                    erro = "Erro ao cadastrar o paciente. Verifique o log do servidor.";
                }
            } catch (IllegalStateException e) {
                erro = "Paciente não cadastrado: este CPF já existe.";
            }

            SimpleDateFormat fmtData     = new SimpleDateFormat("dd/MM/yyyy");
            SimpleDateFormat fmtDataHora = new SimpleDateFormat("dd/MM/yyyy HH:mm:ss");

            if (cadastrou) {
        %>
            <div class="mensagem mensagem-sucesso">Paciente cadastrado com sucesso!</div>
        <%
            } else {
        %>
            <div class="mensagem mensagem-erro"><%= erro %></div>
        <%
            }
        %>

            <dl class="dados">
                <dt>Nome:</dt>
                <dd><%= pac.getNome() %></dd>

                <dt>Nome social:</dt>
                <dd><%= pac.getNomeSocial() == null || pac.getNomeSocial().isEmpty() ? "—" : pac.getNomeSocial() %></dd>

                <dt>CPF:</dt>
                <dd><%= pac.getCpf() == null ? "—" : pac.getCpf() %></dd>

                <dt>Nascimento:</dt>
                <dd><%= pac.getDataNascimento() == null ? "—" : fmtData.format(pac.getDataNascimento()) %></dd>

                <dt>Sexo:</dt>
                <dd><%= pac.getSexo() == null ? "—" : pac.getSexo() %></dd>

                <dt>Telefone:</dt>
                <dd><%= pac.getTelefone() == null || pac.getTelefone().isEmpty() ? "—" : pac.getTelefone() %></dd>

                <dt>E-mail:</dt>
                <dd><%= pac.getEmail() == null || pac.getEmail().isEmpty() ? "—" : pac.getEmail() %></dd>

                <dt>Endereço:</dt>
                <dd><%= pac.getEndereco() == null || pac.getEndereco().isEmpty() ? "—" : pac.getEndereco() %></dd>

                <dt>Cidade:</dt>
                <dd><%= pac.getCidade() == null || pac.getCidade().isEmpty() ? "—" : pac.getCidade() %></dd>

                <% if (cadastrou && pac.getDataCadastro() != null) { %>
                    <dt>Cadastrado em:</dt>
                    <dd><%= fmtDataHora.format(pac.getDataCadastro()) %></dd>
                <% } %>
            </dl>

            <div class="acoes">
            <% if (cadastrou) { %>
                <a href="index.html" class="botao botao-primario">Cadastrar outro paciente</a>
                <a href="../index.html" class="botao botao-secundario">Menu de Pacientes</a>
            <% } else { %>
                <a href="javascript:history.back()" class="botao botao-primario">Voltar e corrigir</a>
                <a href="../index.html" class="botao botao-secundario">Menu de Pacientes</a>
            <% } %>
            </div>
        </div>
    </body>
</html>