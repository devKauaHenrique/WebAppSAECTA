<%-- 
    Document   : pacientes_cad.jsp
    Created on : 30 de nov. de 2026, 15:20:05
    Author     : Kauê Lauredo

    Recebe os dados enviados pelo formulário de cadastro, grava o novo paciente
    no banco de dados e mostra o resultado.
--%>

<%-- Import das classes usadas --%>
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

            // Lê o CPF enviado pelo formulário.
            // Se o campo vier vazio, troca por NULL para gravar NULL no banco
            String cpf = request.getParameter("cpf");
            if (cpf != null && cpf.trim().isEmpty()) {
                cpf = null;
            }

            // Converte a data de nascimento de texto (String) para Date.
            Date dataNascimento = null;
            String data = request.getParameter("dataNascimento");
            if (data != null && !data.isEmpty()) {
                try {
                    dataNascimento = new SimpleDateFormat("yyyy-MM-dd").parse(data);
                } catch (Exception e) {
                    // Se a data for inválida, mostra o erro no console e segue com null
                    System.out.println("Erro na data: " + e);
                }
            }

            // Instância objeto / Entrada de dados dos campos do formulário
            // Cria o objeto Pacientes com os dados que vieram do formulário.
            Pacientes pac = new Pacientes(
                    0,                                    
                    request.getParameter("nome"),          // Nome
                    request.getParameter("nomeSocial"),    // Nome social
                    cpf,                                   // CPF 
                    dataNascimento,                        // Data de nascimento
                    request.getParameter("sexo"),          // Sexo
                    request.getParameter("telefone"),      // Telefone
                    request.getParameter("email"),         // E-mail
                    request.getParameter("endereco"),      // Endereço
                    request.getParameter("cidade")         // Cidade
            );

            // SALVAR - GRAVAR
            // Chama o método cadastrar() que executa o INSERT.
            PacientesDAO pacDAO = new PacientesDAO();
            boolean cadastrou = false;  // Guarda se deu certo 
            String erro = null;         // Guarda a mensagem de erro, se houver

            try {
                cadastrou = pacDAO.cadastrar(pac);
                // Se o DAO retornou false, houve falha ao gravar
                if (!cadastrou) {
                    erro = "Erro ao cadastrar o paciente. Verifique o log do servidor.";
                }
            } catch (IllegalStateException e) {
                // Lançada pelo DAO quando o CPF já existe no banco
                erro = "Paciente não cadastrado: este CPF já existe.";
            }

            // Formatadores usados para mostrar as data
            SimpleDateFormat fmtData     = new SimpleDateFormat("dd/MM/yyyy");
            SimpleDateFormat fmtDataHora = new SimpleDateFormat("dd/MM/yyyy HH:mm:ss");

            // IF e ELSE que confere se o paciente foi cadastrado ou não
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

            <%-- Lista com os valores que o usuário digitou. --%>
            <%-- Nos campos opcionais: se estiver vazio (null ou ""), mostra um traço; senão, mostra o valor. --%>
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

                <%-- Só mostra a data de cadastro se o paciente foi gravado com sucesso --%>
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