<%-- 
    Document   : usuarios_cons_id
    Created on : 30 de nov. de 2026, 17:21:46
    Author     : Kauã Henrique
--%>

<%@page import="model.Usuarios"%>
<%@page import="model.DAO.UsuariosDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link href="../../styles/style.css" rel="stylesheet">
        <title>SAE-CTA - Alterar Usuário</title>
    </head>
    <body>
        <h2>Controle de Usuários (ALTERAR)</h2>
        
        <%
            try {
            int id = Integer.parseInt(request.getParameter("id_usuario"));

            UsuariosDAO userDAO = new UsuariosDAO();

            Usuarios user = userDAO.consultarId(id);

            // Verifica se encontrou o usuário
            if (user.getIdUsuario() == 0) {
        %>
        
        <h3>Usuário não encontrado!</h3>
        <p><a href="index.html">Pesquisar novamente</a></p>

        <%
            } else {
        %>

        <form method="post" action="usuarios_alt.jsp">
            <!-- ID escondido para o UPDATE -->
            <input type="hidden" name="id_usuario" value="<%= user.getIdUsuario() %>">
            <p> Nome:
                <input type="text" name="nome" value="<%= user.getNome() %>" required>
            </p>

            <p> CPF:
                <input type="text" name="cpf" value="<%= user.getCpf() == null ? "" : user.getCpf() %>">
            </p>

            <p> E-mail:
                <input type="email" name="email" value="<%= user.getEmail() == null ? "" : user.getEmail() %>">
            </p>

            <p> Telefone:
                <input type="text" name="telefone" value="<%= user.getTelefone() == null ? "" : user.getTelefone() %>">
            </p>

            <p> Login:
                <input type="text" name="login" value="<%= user.getLogin() %>" required>
            </p>

            <p> Nova senha:
                <input type="password" name="senha" placeholder="Deixe vazio para manter a atual">
            </p>

            <p> Cargo:
                <select name="cargo">
                    <option value="DIRETOR" <%= "DIRETOR".equals(user.getCargo()) ? "selected" : "" %>> Diretor </option>
                    <option value="ADMINISTRATIVO" <%= "ADMINISTRATIVO".equals(user.getCargo()) ? "selected" : "" %>> Administrativo </option>
                    <option value="ENFERMEIRO" <%= "ENFERMEIRO".equals(user.getCargo()) ? "selected" : "" %>> Enfermeiro </option>
                    <option value="MEDICO" <%= "MEDICO".equals(user.getCargo()) ? "selected" : "" %>> Médico </option>
                </select>
            </p>

            <p> Status:
                <select name="status">
                    <option value="ATIVO" <%= "ATIVO".equals(user.getStatus()) ? "selected" : "" %>> Ativo </option> 
                    <option value="INATIVO" <%= "INATIVO".equals(user.getStatus()) ? "selected" : "" %>> Inativo </option>
                </select>
            </p>

            <p>
                <input type="submit" value="Salvar Alterações">
                <input type="reset" value="Limpar">
            </p>
        </form>

        <%
            }

        } catch(Exception ex) {
            out.println("<h3>Erro: " + ex + "</h3>");
        }
        %>

        <p>
            <a href="index.html">Voltar</a>
        </p>
    </body>
</html>
