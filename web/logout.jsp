<%-- 
    Document   : logout
    Created on : 30 de nov. de 2026, 16:11:55
    Author     : Kauã Henrique
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    session.invalidate(); // apaga o usuário da sessão
    response.sendRedirect("index.jsp");
%>