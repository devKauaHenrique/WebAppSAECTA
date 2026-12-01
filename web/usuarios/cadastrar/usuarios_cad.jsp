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
        <title>SAE-CTA - Usuários</title>
    </head>
    <body>
        <h2>Controle de Usuários (CRTL) - CADASTRAR</h2>
        
        <%
            request.setCharacterEncoding("UTF-8"); 

            // CPF vazio vira NULL
            String cpf = request.getParameter("cpf");
            if (cpf != null && cpf.trim().isEmpty()) {
                cpf = null;
            }

            // Instância objeto
            Usuarios user = new Usuarios(
                    0,
                    request.getParameter("nome"),
                    cpf,
                    request.getParameter("email"),
                    request.getParameter("telefone"),
                    request.getParameter("login"),
                    request.getParameter("senha"),
                    request.getParameter("cargo"),
                    request.getParameter("status"));

            //SALVAR - GRAVAR
            UsuariosDAO userDAO = new UsuariosDAO();

            if (userDAO.cadastrar(user) == true) {
                out.println("<br> <b>Usuário cadastrado com sucesso!!!</b> ");
            } else {
                out.println("<br> <b>Usuário NÃO cadastrado! (login ou CPF já existe)</b> ");
            }

            // Saída / Processamento (a senha não é exibida)
            out.println("<br><br> <b>Nome.....:</b> " + user.getNome());
            out.println("<br> <b>CPF......:</b> " + (user.getCpf() == null ? "" : user.getCpf()));
            out.println("<br> <b>E-mail...:</b> " + user.getEmail());
            out.println("<br> <b>Telefone.:</b> " + user.getTelefone());
            out.println("<br> <b>Login....:</b> " + user.getLogin());
            out.println("<br> <b>Cargo....:</b> " + user.getCargo());
            out.println("<br> <b>Status...:</b> " + user.getStatus());
        %>
        
        <p> <a href="index.html">Cadastrar outro usuário</a> | <a href="../index.html">Menu de Usuários</a> </p>
        
    </body>
</html>
