<%-- 
    Document   : logout.jsp
    Created on : 30 de nov. de 2026, 15:20:05
    Author     : Kauã Henrique

    Encerra a sessão do usuário (logout) e volta para a tela de login.
    É chamada pelo botão "Sair" do dashboard.jsp.
    Esta página não mostra nada na tela, só redireciona.
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    // invalidate(): destroi a sessão inteira, apagando o "usuarioLogado"
    // e tudo mais que estava guardado nela. Depois disso o usuário deixa de estar logado.
    session.invalidate(); // apaga o usuário da sessão

    // sendRedirect: manda o navegador abrir outra página (aqui, a tela de login)
    response.sendRedirect("index.jsp");
%>