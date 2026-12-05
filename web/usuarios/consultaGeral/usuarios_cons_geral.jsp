<%-- 
    Document   : usuarios_cons_geral.jsp
    Created on : 30 de nov. de 2026, 15:20:05
    Author     : Kauã Henrique

    Consulta todos os usuários cadastrados no banco de dados e mostra
    o resultado em uma tabela. Cada linha tem um link para editar o usuário.
--%>

<%-- Import das classes usadas --%>
<%@page import="java.text.SimpleDateFormat"%>
<%@page import="java.util.List"%>
<%@page import="model.Usuarios"%>
<%@page import="model.DAO.UsuariosDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <link href="../../styles/style.css" rel="stylesheet">
        <title>SAE-CTA - Listar Usuários</title>
    </head>
    <body>
        <div class="container largo">
            <h2>Usuários cadastrados</h2>
        <%
            request.setCharacterEncoding("UTF-8");

            // Consultar geral
            // Chama o método consultaGeral() que executa o SELECT de todos os usuários.
            UsuariosDAO userDAO = new UsuariosDAO();
            List<Usuarios> lista = userDAO.consultaGeral();

            // Formatos de data usados para mostrar as datas na tela
            SimpleDateFormat fmtData = new SimpleDateFormat("dd/MM/yyyy");
            SimpleDateFormat fmtHora = new SimpleDateFormat("HH:mm");

            // lista é null se o banco deu erro (ver Output do NetBeans)
            if (lista == null) {
        %>
            <%-- Caso 1: erro no banco --%>
            <div class="mensagem mensagem-erro">
                Não foi possível carregar os usuários. Verifique a conexão com o banco de dados.
            </div>
        <%
            } else if (lista.isEmpty()) {
        %>
            <%-- Caso 2: banco funcionou, mas não há ninguém cadastrado. Oferece botão para cadastrar --%>
            <div class="vazio">
                <p>Nenhum usuário cadastrado ainda.</p>
                <a href="../cadastrar/index.html" class="botao botao-primario">Cadastrar o primeiro usuário</a>
            </div>
        <%
            } else {
        %>
            <%-- Caso 3: há usuários. --%>
            <div class="barra-lista">
                <span class="contagem">
                    <b><%= lista.size() %></b> <%= lista.size() == 1 ? "usuário cadastrado" : "usuários cadastrados" %>
                </span>
                <a href="../cadastrar/index.html" class="botao botao-primario">+ Novo usuário</a>
            </div>

            <%-- tabela-rolagem: permite rolar a tabela para o lado em telas pequenas --%>
            <div class="tabela-rolagem">
                <table>
                    <tr>
                        <th>Id.</th>
                        <th>Usuário</th>
                        <th>CPF</th>
                        <th>Contato</th>
                        <th>Cargo</th>
                        <th>Status</th>
                        <th>Cadastro</th>
                        <th>Ações</th>
                    </tr>
                <%
                    // Percorre a lista: cada volta do for cria uma linha da tabela com um usuário (u)
                    for (Usuarios u : lista) {

                        // CPF salvo só com números vira 000.000.000-00 na tela
                        // matches("\\d{11}") confere se tem exatamente 11 dígitos.
                        String cpfExib = u.getCpf() == null ? "" : u.getCpf();
                        if (cpfExib.matches("\\d{11}")) {
                            cpfExib = cpfExib.substring(0, 3) + "." + cpfExib.substring(3, 6) + "."
                                    + cpfExib.substring(6, 9) + "-" + cpfExib.substring(9);
                        }

                        // ADMINISTRATIVO -> Administrativo
                        // Deixa só a primeira letra maiúscula e o resto minúsculo, para ficar mais bonito na tela
                        String cargo = u.getCargo() == null ? "" : u.getCargo();
                        if (!cargo.isEmpty()) {
                            cargo = cargo.substring(0, 1).toUpperCase() + cargo.substring(1).toLowerCase();
                        }

                        // Guarda true se o status for ATIVO.
                        boolean ativo = "ATIVO".equalsIgnoreCase(u.getStatus());
                %>
                    <tr>
                        <td class="col-id"><%= u.getIdUsuario() %></td>
                        <td>
                            <span class="linha-principal"><%= u.getNome() %></span>
                            <span class="linha-secundaria">Login: <%= u.getLogin() %></span>
                        </td>
                        <td class="nowrap"><%= cpfExib %></td>
                        <td>
                            <span class="linha-principal"><%= u.getTelefone() == null ? "" : u.getTelefone() %></span>
                            <span class="linha-secundaria"><%= u.getEmail() == null ? "" : u.getEmail() %></span>
                        </td>
                        <td><%= cargo %></td>
                        <td>
                            <span class="selo <%= ativo ? "selo-ativo" : "selo-inativo" %>">
                                <%= ativo ? "Ativo" : "Inativo" %>
                            </span>
                        </td>
                        <td class="nowrap">
                            <% if (u.getDataCadastro() != null) { %>
                                <span class="linha-principal"><%= fmtData.format(u.getDataCadastro()) %></span>
                                <span class="linha-secundaria"><%= fmtHora.format(u.getDataCadastro()) %></span>
                            <% } %>
                        </td>

                        <td class="nowrap">
                            <a href="../alterar/usuarios_cons_id.jsp?id_usuario=<%= u.getIdUsuario() %>" class="link-acao">Editar</a>
                        </td>
                    </tr>
                <%
                    }
                %>
                </table>
            </div>
        <%
            }
        %>
            <div class="menu-voltar">
                <a href="../index.html">← Voltar ao menu</a>
            </div>
        </div>
    </body>
</html>