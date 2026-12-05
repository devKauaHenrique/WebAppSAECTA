<%-- 
    Document   : login_valida.jsp
    Created on : 30 de nov. de 2026, 15:20:05
    Author     : Kauã Henrique

    Recebe o login e a senha digitados na tela de login (index.jsp), confere no
    banco de dados e decide para onde enviar o usuário: se estiver correto,
    cria a sessão e vai para o dashboard; se não, volta para o login com erro.
    Esta página não mostra nada na tela, só redireciona.
--%>

<%-- Import das classes usadas --%>
<%@page import="model.Usuarios"%>
<%@page import="model.DAO.UsuariosDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    request.setCharacterEncoding("UTF-8");
 
    // Os nomes "login" e "senha" são os atributos name dos campos do index.jsp.
    String login = request.getParameter("login");
    String senha = request.getParameter("senha");
    
    // Consulta no banco: login + senha + status ATIVO
    // O método autenticar() executa o SELECT e retorna o usuário se encontrar
    // ou null se o login/senha estiverem errados (ou o usuário estiver inativo).
    UsuariosDAO userDAO = new UsuariosDAO();
    Usuarios user = userDAO.autenticar(login, senha);
    
    // IF e ELSE que confere se o login foi aceito ou não
    if (user != null) {
        // Login correto: guarda o usuário na sessão e vai para o Dashboard
        // A sessão mantém o usuário "logado" entre as páginas.
        // O nome "usuarioLogado" é o mesmo lido no dashboard.jsp e no usuarios_ex.jsp.
        session.setAttribute("usuarioLogado", user);
        // sendRedirect: manda o navegador abrir outra página (aqui, o dashboard)
        response.sendRedirect("dashboard.jsp");
    } else {
        // Login incorreto: volta para o login mostrando a mensagem de erro
        // O ?erro=1 na URL é lido pelo index.jsp para exibir "Login ou senha inválidos."
        response.sendRedirect("index.jsp?erro=1");
    }
    
%>