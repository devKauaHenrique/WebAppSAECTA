<%-- 
    Document   : usuarios_alt.jsp
    Created on : 30 de nov. de 2026, 15:20:05
    Author     : Kauã Henrique

    Recebe os dados enviados pelo formulário de edição, grava a alteração
    no banco de dados e mostra o resultado.
--%>

<%-- Import das classes usadas--%>
<%@page import="model.Usuarios"%>
<%@page import="model.DAO.UsuariosDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <link href="../../styles/style.css" rel="stylesheet">
        <title>SAE-CTA - Alterar Usuário</title>
    </head>
    <body>
        <div class="container medio">
            <h2>Alterar Usuário</h2>

        <%
            request.setCharacterEncoding("UTF-8");

            // CPF vazio vira NULL
            // Se o campo vier vazio, troca por NULL para gravar NULL no banco
            String cpf = request.getParameter("cpf");
            if (cpf != null && cpf.trim().isEmpty()) {
                cpf = null;
            }

            // ID do usuário
            // Lê o ID do usuário enviado pelo campo escondido do formulário.
            // Se o ID não vier ou for inválido, ocorre erro.
            int id = Integer.parseInt(request.getParameter("id_usuario"));

            // Senha em branco = manter a atual
            // novaSenha guarda se o usuário digitou uma senha nova (true) ou deixou em branco (false).
            String senha = request.getParameter("senha");
            boolean novaSenha = senha != null && !senha.isEmpty();

            // Cria o objeto
            // Instância objeto / Entrada de dados dos campos editáveis
            // Cria o objeto Usuarios com os dados que vieram do formulário.
            Usuarios user = new Usuarios(
                    id,                                  // ID do usuário que vai ser alterado
                    request.getParameter("nome"),        // Novo nome
                    cpf,                                 // Novo CPF 
                    request.getParameter("email"),       // Novo e-mail
                    request.getParameter("telefone"),    // Novo telefone
                    request.getParameter("login"),       // Novo login
                    senha,                               // Nova senha 
                    request.getParameter("cargo"),       // Novo cargo
                    request.getParameter("status")       // Novo status
            );

            // Chama o método alterar() que executa o UPDATE.
            UsuariosDAO userDAO = new UsuariosDAO();
            boolean alterou = userDAO.alterar(user);

            // IF e ELSE que confere se o usuário foi alterado ou não
            if (alterou) {
        %>
            <div class="mensagem mensagem-sucesso">Usuário alterado com sucesso!</div>
        <%
            } else {
        %>
            <div class="mensagem mensagem-erro">
                Erro ao alterar o usuário. O login ou o CPF informado pode já estar em uso por outro usuário.
            </div>
        <%
            }
        %>
            <%-- A senha nunca é exibida, só se foi trocada ou mantida --%>
            <%-- Lista com os valores que o usuário alterou. --%>
            <dl class="dados">
                <dt>ID</dt>
                <dd><%= user.getIdUsuario() %></dd>

                <dt>Nome</dt>
                <dd><%= user.getNome() %></dd>

                <dt>CPF</dt>
                <dd><%= user.getCpf() == null ? "—" : user.getCpf() %></dd>

                <dt>E-mail</dt>
                <dd><%= user.getEmail() == null || user.getEmail().isEmpty() ? "—" : user.getEmail() %></dd>

                <dt>Telefone</dt>
                <dd><%= user.getTelefone() == null || user.getTelefone().isEmpty() ? "—" : user.getTelefone() %></dd>

                <dt>Login</dt>
                <dd><%= user.getLogin() %></dd>

                <dt>Cargo</dt>
                <dd><%= user.getCargo() == null ? "—" : user.getCargo() %></dd>

                <dt>Status</dt>
                <dd><%= user.getStatus() == null ? "—" : user.getStatus() %></dd>

                <%-- Só mostra a situação da senha se a alteração deu certo --%>
                <% if (alterou) { %>
                    <dt>Senha</dt>
                    <dd><%= novaSenha ? "Alterada" : "Mantida" %></dd>
                <% } %>
            </dl>

            <div class="acoes">
            <% if (alterou) { %>
                <a href="index.html" class="botao botao-primario">Alterar outro usuário</a>
                <a href="../index.html" class="botao botao-secundario">Menu de Usuários</a>
            <% } else { %>
                <%-- Erro: history.back() volta à página anterior (o formulário já preenchido) --%>
                <a href="javascript:history.back()" class="botao botao-primario">Voltar e corrigir</a>
                <a href="../index.html" class="botao botao-secundario">Menu de Usuários</a>
            <% } %>
            </div>
        </div>
    </body>
</html>