<%-- 
    Document   : login_valida.jsp
    Created on : 30 de nov. de 2026, 15:20:05
    Author     : Kauã Henrique
--%>

<%@page import="model.Usuarios"%>
<%@page import="model.DAO.UsuariosDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    
    request.setCharacterEncoding("UTF-8");
    
    // Entrada dos dados: valores digitados no form.
    String login = request.getParameter("login");
    String senha = request.getParameter("senha");
    
    // Consulta no banco: login + senha + status ATIVO
    UsuariosDAO userDAO = new UsuariosDAO();
    Usuarios user = userDAO.autenticar(login, senha);
    
    if (user != null) {
        // Login correto: guarda o usuário na sessão e vai para o Dashboard
        session.setAttribute("usuarioLogado", user);
        response.sendRedirect("dashboard.jsp");
    } else {
        // Login incorreto: volta para o login mostrando a mensagem de erro
        response.sendRedirect("index.jsp?erro=1");
    }
    
%>
