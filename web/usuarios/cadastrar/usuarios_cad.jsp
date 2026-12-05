<%-- 
    Document   : usuarios_cad.jsp
    Created on : 30 de nov. de 2026, 15:20:05
    Author     : Kauã Henrique

    Recebe os dados enviados pelo formulário de cadastro, grava o novo usuário
    no banco de dados e mostra o resultado.
--%>

<%-- Import das classes usadas --%>
<%@page import="model.Usuarios"%>
<%@page import="model.DAO.UsuariosDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <link href="../../styles/style.css" rel="stylesheet">
        <title>SAE-CTA - Cadastrar Usuário</title>
    </head>
    <body>
        <div class="container medio">
            <h2>Cadastrar Usuário</h2>

        <%
            request.setCharacterEncoding("UTF-8");

            // CPF vazio vira NULL
            // Lê o CPF enviado pelo formulário.
            // Se o campo vier vazio, troca por NULL para gravar NULL no banco
            String cpf = request.getParameter("cpf");
            if (cpf != null && cpf.trim().isEmpty()) {
                cpf = null;
            }

            // Instância objeto
            // Cria o objeto Usuarios com os dados que vieram do formulário.
            Usuarios user = new Usuarios(
                    0,                                   // ID 0
                    request.getParameter("nome"),        // Nome
                    cpf,                                 // CPF
                    request.getParameter("email"),       // E-mail
                    request.getParameter("telefone"),    // Telefone
                    request.getParameter("login"),       // Login
                    request.getParameter("senha"),       // Senha
                    request.getParameter("cargo"),       // Cargo
                    request.getParameter("status"));     // Status

            // Salvar/Gravar usuário
            // Chama o método cadastrar() que executa o INSERT.
            UsuariosDAO userDAO = new UsuariosDAO();
            boolean cadastrou = userDAO.cadastrar(user);

            // IF e ELSE que confere se o usuário foi cadastrado ou não
            if (cadastrou) {
        %>
            <div class="mensagem mensagem-sucesso">Usuário cadastrado com sucesso!</div>
        <%
            } else {
        %>
            <div class="mensagem mensagem-erro">
                Usuário não cadastrado. O login ou o CPF informado já existe.
            </div>
        <%
            }
        %>

            <%-- Todos os dados exibidos, exceto id, senha e data do cadastro --%>
            <%-- Nos campos opcionais: se estiver vazio (null ou ""), mostra um traço; senão, mostra o valor. --%>
            <dl class="dados">
                <dt>Nome:</dt>
                <dd><%= user.getNome() %></dd>

                <dt>CPF:</dt>
                <dd><%= user.getCpf() == null ? "—" : user.getCpf() %></dd>

                <dt>E-mail:</dt>
                <dd><%= user.getEmail() == null || user.getEmail().isEmpty() ? "—" : user.getEmail() %></dd>

                <dt>Telefone:</dt>
                <dd><%= user.getTelefone() == null || user.getTelefone().isEmpty() ? "—" : user.getTelefone() %></dd>

                <dt>Login:</dt>
                <dd><%= user.getLogin() %></dd>

                <dt>Cargo:</dt>
                <dd><%= user.getCargo() == null ? "—" : user.getCargo() %></dd>

                <dt>Status:</dt>
                <dd><%= user.getStatus() == null ? "—" : user.getStatus() %></dd>
            </dl>

            <div class="acoes">
            <% if (cadastrou) { %>
                <a href="index.html" class="botao botao-primario">Cadastrar outro usuário</a>
                <a href="../index.html" class="botao botao-secundario">Menu de Usuários</a>
            <% } else { %>
                <a href="javascript:history.back()" class="botao botao-primario">Voltar e corrigir</a>
                <a href="../index.html" class="botao botao-secundario">Menu de Usuários</a>
            <% } %>
            </div>
        </div>
    </body>
</html>