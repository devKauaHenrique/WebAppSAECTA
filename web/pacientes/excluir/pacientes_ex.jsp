<%-- 
    Document   : usuarios_cad
    Created on : 30 de nov. de 2026, 16:24:56
    Author     : Kauã Henrique
--%>

<%@page import="model.DAO.PacientesDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>SAE-CTA - Excluir Paciente</title>
        <link href="../../styles/style.css" rel="stylesheet">
    </head>
    <body>
        <h2>Controle de Pacientes (CRTL) - EXCLUIR</h2>

        <%
            request.setCharacterEncoding("UTF-8"); 

            // Entrada
            int id = Integer.parseInt(request.getParameter("id_paciente"));

            // Apagar Id
            PacientesDAO pacDAO = new PacientesDAO();

            if (pacDAO.excluir(id) == true) {
                out.println("<br> <b>Paciente excluído com sucesso!!!</b> ");
            } else {
                out.println("<br> <b>Paciente NÃO excluído.</b> ");
                out.println("<br> O id pode não existir, ou o paciente já possui atendimentos registrados.");
            }
        %>

        <p>
            <a href="index.html">Excluir outro paciente</a> |
            <a href="../index.html">Menu de Pacientes</a>
        </p>
    </body>
</html>
