<%-- 
    Document   : usuarios_ex.jsp
    Created on : 30 de nov. de 2026, 15:20:05
    Author     : Kauã Henrique

    Recebe o ID enviado pelo formulário de exclusão, apaga o usuário
    do banco de dados e mostra o resultado. Impede que o usuário logado
    exclua a si mesmo.
--%>

<%-- Import das classes usadas--%>
<%@page import="model.Usuarios"%>
<%@page import="model.DAO.UsuariosDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <link href="../../styles/style.css" rel="stylesheet">
        <title>SAE-CTA - Excluir Usuário</title>
    </head>
    <body>
        <div class="container">
            <h2>Excluir Usuário</h2>

        <%
            request.setCharacterEncoding("UTF-8");

            // Entrada
            // Lê o ID do usuário enviado pelo campo do formulário.
            // Se o ID não vier ou for inválido, ocorre erro.
            int id = Integer.parseInt(request.getParameter("id_usuario"));

            // Quem está logado não pode excluir a si mesmo
            // Busca na sessão o usuário que fez login (guardado no momento do login).
            // proprioUsuario é true se o ID a excluir for o mesmo do usuário logado.
            Usuarios logado = (Usuarios) session.getAttribute("usuarioLogado");
            boolean proprioUsuario = logado != null && logado.getIdUsuario() == id;

            // Apagar pelo ID
            // excluiu começa como falso; só tenta excluir se NÃO for o próprio usuário.
            boolean excluiu = false;
            if (!proprioUsuario) {
                // Chama o método excluir() que executa o DELETE.
                UsuariosDAO userDAO = new UsuariosDAO();
                excluiu = userDAO.excluir(id);
            }

            if (proprioUsuario) {
        %>
            <%-- Caso 1: bloqueado. Mostra aviso e nada é excluído --%>
            <div class="mensagem mensagem-aviso">
                Você não pode excluir o usuário com o qual está logado.
            </div>
        <%
            } else if (excluiu) {
        %>
            <%-- Caso 2: sucesso, mostra mensagem verde --%>
            <div class="mensagem mensagem-sucesso">Usuário excluído com sucesso!</div>
        <%
            } else {
        %>
            <%-- Caso 3: erro, mostra mensagem vermelha com os motivos mais prováveis --%>
            <div class="mensagem mensagem-erro">
                Usuário não excluído. O ID pode não existir, ou o usuário já possui atendimentos registrados.
                Nesse caso, altere o status dele para Inativo.
            </div>
        <%
            }
        %>
            <div class="acoes">
            <% if (excluiu) { %>
                <a href="index.html" class="botao botao-primario">Excluir outro usuário</a>
            <% } else { %>
                <a href="index.html" class="botao botao-primario">Tentar outro ID</a>
            <% } %>
                <a href="../index.html" class="botao botao-secundario">Menu de Usuários</a>
            </div>
        </div>
    </body>
</html>