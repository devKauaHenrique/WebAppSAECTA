<%-- 
    Document   : usuarios_cad
    Created on : 30 de nov. de 2026, 16:24:56
    Author     : Kauã Henrique
--%>

<%@page import="model.DAO.UsuariosDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>SAE-CTA - Excluir Usuário</title>
        <link href="../../styles/style.css" rel="stylesheet">
    </head>
    <body>
        <h2>Controle de Usuários (CRTL) - EXCLUIR</h2>

        <%
            request.setCharacterEncoding("UTF-8"); 

            // Entrada
            int id = Integer.parseInt(request.getParameter("id_usuario"));

            // Apagar Id
            UsuariosDAO userDAO = new UsuariosDAO();

            if (userDAO.excluir(id) == true) {
                out.println("<br> <b>Usuário excluído com sucesso!!!</b> ");
            } else {
                out.println("<br> <b>Usuário NÃO excluído.</b> ");
                out.println("<br> O id pode não existir, ou o usuário já possui atendimentos registrados.");
            }
        %>

        <p>
            <a href="index.html">Excluir outro usuário</a> |
            <a href="../index.html">Menu de Usuários</a>
        </p>
    </body>
</html>
