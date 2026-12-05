<%-- 
    Document   : index.jsp
    Created on : 30 de nov. de 2026, 15:20:05
    Author     : Kauã Henrique

    Tela de login do sistema. O usuário digita login e senha e o formulário
    envia os dados para o login_valida.jsp, que confere no banco e cria a sessão.
    Se o login falhar, volta para esta tela com uma mensagem de erro.
--%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link href="styles/style.css" rel="stylesheet">
        <title>SAE-CTA - Login</title>
    </head>
    <body class="pagina-login">
        <div class="container">
            <h2>SAE-CTA - Login</h2>

            <%-- Mensagem de erro: o login_valida.jsp redireciona para esta página com ?erro=1
                 quando o login ou a senha estão errados. --%>
            <% if ("1".equals(request.getParameter("erro"))) { %>
                <p><b>Login ou senha inválidos.</b></p>
            <% } %>

            <form method="post" action="login_valida.jsp">
                <p>Login: <input type="text" name="login" class="campo-login" required></p>
                <p>Senha: <input type="password" name="senha" class="campo-login" required></p>

                <div class="acoes">
                    <input type="submit" value="Entrar" class="botao botao-primario-login">
                    <input type="reset" value="Limpar"class="botao botao-secundario-login">
                </div>
            </form>
        </div>
</body>
</html>