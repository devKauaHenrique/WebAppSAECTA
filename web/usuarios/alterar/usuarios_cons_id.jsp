<%-- 
    Document   : usuarios_cons_id.jsp
    Created on : 30 de nov. de 2026, 15:20:05
    Author     : Kauã Henrique

    Recebe o ID digitado na tela de busca, consulta o usuário no banco de dados
    e mostra um formulário já preenchido com os dados atuais para o usuário editar.
    Ao salvar, os dados são enviados para o usuarios_alt.jsp.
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
        <title>SAE-CTA - Alterar Usuário</title>
    </head>
    <body>
        <div class="container medio">
            <h2>Alterar Usuário</h2>

        <%
            // O try/catch captura qualquer erro (ex.: ID vazio ou inválido)
            // e mostra a mensagem na tela em vez de quebrar a página.
            try {
            // Lê o ID enviado pelo formulário da tela de busca
            // Se o ID não vier ou for inválido, ocorre erro e cai no catch.
            int id = Integer.parseInt(request.getParameter("id_usuario"));

            // Chama o método consultarId() que executa o SELECT do usuário.
            UsuariosDAO userDAO = new UsuariosDAO();
            Usuarios user = userDAO.consultarId(id);

            // Verifica se encontrou o usuário (null = erro de banco)
            // IF e ELSE que confere se o usuário foi encontrado ou não
            if (user == null || user.getIdUsuario() == 0) {
        %>

            <%-- Usuário não existe: mostra o erro e um botão para pesquisar de novo --%>
            <div class="mensagem mensagem-erro">Usuário não encontrado.</div>
            <div class="acoes">
                <a href="index.html" class="botao botao-secundario">Pesquisar novamente</a>
            </div>

        <%
            } else {
        %>

            <form method="post" action="usuarios_alt.jsp" class="formulario">
                <!-- ID escondido para o UPDATE -->
                <input type="hidden" name="id_usuario" value="<%= user.getIdUsuario() %>">

                <div class="grupo grupo-cheio">
                    <label for="nome">Nome <span class="obrigatorio">*</span></label>
                    <input type="text" id="nome" name="nome" class="campo" maxlength="100"
                           value="<%= user.getNome() %>" required>
                </div>

                <div class="grupo">
                    <label for="cpf">CPF</label>
                    <input type="text" id="cpf" name="cpf" class="campo" maxlength="14"
                           value="<%= user.getCpf() == null ? "" : user.getCpf() %>">
                </div>

                <div class="grupo">
                    <label for="telefone">Telefone</label>
                    <input type="tel" id="telefone" name="telefone" class="campo" maxlength="20"
                           value="<%= user.getTelefone() == null ? "" : user.getTelefone() %>">
                </div>

                <div class="grupo grupo-cheio">
                    <label for="email">E-mail</label>
                    <input type="email" id="email" name="email" class="campo" maxlength="100"
                           value="<%= user.getEmail() == null ? "" : user.getEmail() %>">
                </div>

                <div class="grupo">
                    <label for="login">Login <span class="obrigatorio">*</span></label>
                    <input type="text" id="login" name="login" class="campo" maxlength="50" autocomplete="off"
                           value="<%= user.getLogin() %>" required>
                </div>

                <div class="grupo">
                    <label for="senha">Nova senha</label>
                    <input type="password" id="senha" name="senha" class="campo" autocomplete="new-password"
                           placeholder="Deixe vazio para manter a atual">
                </div>

                <div class="grupo">
                    <label for="cargo">Cargo</label>
                    <select id="cargo" name="cargo" class="campo">
                        <option value="DIRETOR" <%= "DIRETOR".equals(user.getCargo()) ? "selected" : "" %>>Diretor</option>
                        <option value="ADMINISTRATIVO" <%= "ADMINISTRATIVO".equals(user.getCargo()) ? "selected" : "" %>>Administrativo</option>
                        <option value="ENFERMEIRO" <%= "ENFERMEIRO".equals(user.getCargo()) ? "selected" : "" %>>Enfermeiro</option>
                        <option value="MEDICO" <%= "MEDICO".equals(user.getCargo()) ? "selected" : "" %>>Médico</option>
                    </select>
                </div>

                <div class="grupo">
                    <label for="status">Status</label>
                    <select id="status" name="status" class="campo">
                        <option value="ATIVO" <%= "ATIVO".equals(user.getStatus()) ? "selected" : "" %>>Ativo</option>
                        <option value="INATIVO" <%= "INATIVO".equals(user.getStatus()) ? "selected" : "" %>>Inativo</option>
                    </select>
                </div>

                <p class="formulario-nota">
                    Usuário nº <b><%= user.getIdUsuario() %></b> · <span class="obrigatorio">*</span> Campo obrigatório
                </p>

                <div class="acoes">
                    <input type="submit" value="Salvar alterações" class="botao botao-primario">
                    <input type="reset" value="Desfazer" class="botao botao-secundario">
                </div>
            </form>

       <%
            }
        } catch(Exception ex) {
        %>
            <div class="mensagem mensagem-erro">Erro: <%= ex %></div>
        <%
        }
        %>
            <div class="menu-voltar">
                <a href="index.html">← Voltar à pesquisa</a>
            </div>
        </div>
    </body>
</html>