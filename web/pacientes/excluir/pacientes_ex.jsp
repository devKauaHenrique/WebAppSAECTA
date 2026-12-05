<%-- 
    Document   : pacientes_ex.jsp
    Created on : 30 de nov. de 2026, 15:20:05
    Author     : Kauê Lauredo

    Recebe o ID enviado pelo formulário de exclusão, apaga o paciente
    do banco de dados e mostra o resultado.
--%>

<%-- Import da classe usada --%>
<%@page import="model.DAO.PacientesDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <link href="../../styles/style.css" rel="stylesheet">
        <title>SAE-CTA - Excluir Paciente</title>
    </head>
    <body>
        <div class="container">
            <h2>Excluir Paciente</h2>

        <%
            request.setCharacterEncoding("UTF-8");

            // Lê o ID do paciente enviado pelo campo do formulário.
            // Se o ID não vier ou for inválido, ocorre erro.
            int id = Integer.parseInt(request.getParameter("id_paciente"));

            // Apagar pelo ID
            // Chama o método excluir() que executa o DELETE.
            PacientesDAO pacDAO = new PacientesDAO();

            // IF e ELSE que confere se o paciente foi excluído ou não
            // (excluir() retorna true se deu certo e false se falhou)
            if (pacDAO.excluir(id)) {
        %>
            <div class="mensagem mensagem-sucesso">Paciente excluído com sucesso!</div>
        <%
            } else {
        %>
            <div class="mensagem mensagem-erro">
                Paciente não excluído. O ID pode não existir, ou o paciente já possui atendimentos registrados.
            </div>
        <%
            }
        %>
            <div class="acoes">
                <a href="index.html" class="botao botao-primario">Excluir outro paciente</a>
                <a href="../index.html" class="botao botao-secundario">Menu de Pacientes</a>
            </div>
        </div>
    </body>
</html>