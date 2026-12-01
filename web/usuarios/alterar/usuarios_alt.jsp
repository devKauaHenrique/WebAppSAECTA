<%-- 
    Document   : usuarios_cad
    Created on : 30 de nov. de 2026, 16:24:56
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
        <title>SAE-CTA - Alterar Usuários</title>
    </head>
    <body>
        <h2>Controle de Usuários (CRTL) - ALTERAR</h2>
        
        <%
        request.setCharacterEncoding("UTF-8");
        
        // CPF vazio vira NULL
        String cpf = request.getParameter("cpf");
        if (cpf != null && cpf.trim().isEmpty()) {
            cpf = null;
        }

        // ID do usuário
        int id = Integer.parseInt(request.getParameter("id_usuario"));

        // Cria o objeto
        Usuarios user = new Usuarios(
                id,
                request.getParameter("nome"),
                cpf,
                request.getParameter("email"),
                request.getParameter("telefone"),
                request.getParameter("login"),
                request.getParameter("senha"),
                request.getParameter("cargo"),
                request.getParameter("status")
        );

        UsuariosDAO userDAO = new UsuariosDAO();

        if (userDAO.alterar(user)) {
            out.println("<br><b>Usuário alterado com sucesso!</b>");
        } else {
            out.println("<br><b>Erro ao alterar o usuário.</b>");
        }

        // Exibe os dados alterados
        out.println("<br><br><b>ID.......:</b> " + user.getIdUsuario());
        out.println("<br><b>Nome.....:</b> " + user.getNome());
        out.println("<br><b>CPF......:</b> " + (user.getCpf() == null ? "" : user.getCpf()));
        out.println("<br><b>E-mail...:</b> " + user.getEmail());
        out.println("<br><b>Telefone.:</b> " + user.getTelefone());
        out.println("<br><b>Login....:</b> " + user.getLogin());
        out.println("<br><b>Cargo....:</b> " + user.getCargo());
        out.println("<br><b>Status...:</b> " + user.getStatus());
    %>

    <p>
        <a href="index.html">Alterar outro usuário</a> |
        <a href="../index.html">Menu de Usuários</a>
    </p>

    </body>
</html>
