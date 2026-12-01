<%-- 
    Document   : login
    Created on : 30 de nov. de 2026, 15:57:55
    Author     : Kauã Henrique
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link href="styles/style.css" rel="stylesheet">
        <title>SAE-CTA - Login</title>
    </head>
    <body>
        <h2>SAE-CTA - Login</h2>
        
        <% if ("1".equals(request.getParameter("erro"))) { %>
            <p><b>Login ou senha inválidos.</b></p>
        <%} %>
        
        <form method="post" action="login_valida.jsp">
            
            <p>Login <input type="text" name="login" required></p>
            <p>Senha <input type="password" name="senha" required></p>
            <p>
                <input type="submit" value="Entrar">
                <input type="reset" value="Limpar">
            </p>
            
        </form>
    </body>
</html>
