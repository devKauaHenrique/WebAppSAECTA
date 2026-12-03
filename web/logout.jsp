<%-- 
    Document   : logout.jsp
    Created on : 30 de nov. de 2026, 15:20:05
    Author     : Kauã Henrique
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    session.invalidate(); // apaga o usuário da sessão
    response.sendRedirect("index.jsp");
%>