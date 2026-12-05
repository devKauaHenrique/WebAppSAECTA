<%-- 
    Document   : pacientes_cons_geral.jsp
    Created on : 30 de nov. de 2026, 15:20:05
    Author     : Kauê Lauredo

    Consulta todos os pacientes cadastrados no banco de dados e mostra
    o resultado em uma tabela. Cada linha tem um link para editar o paciente.
--%>

<%-- Import das classes usadas --%>
<%@page import="java.util.List"%>
<%@page import="java.util.ArrayList"%>
<%@page import="java.text.SimpleDateFormat"%>
<%@page import="model.Pacientes"%>
<%@page import="model.DAO.PacientesDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <link href="../../styles/style.css" rel="stylesheet">
        <title>SAE-CTA - Listar Pacientes</title>
    </head>
    <body>
        <div class="container largo">
            <h2>Pacientes cadastrados</h2>
        <%
            request.setCharacterEncoding("UTF-8");

            // Consultar geral
            // Chama o método consultaGeral() que executa o SELECT de todos os pacientes.
            PacientesDAO pacDAO = new PacientesDAO();
            List<Pacientes> lista = pacDAO.consultaGeral();

            // Formatos de data usados para mostrar as datas na tela
            SimpleDateFormat fmtData     = new SimpleDateFormat("dd/MM/yyyy");
            SimpleDateFormat fmtHora = new SimpleDateFormat("HH:mm");

            // lista é null se o banco deu erro
            if (lista == null) {
        %>
            <div class="mensagem mensagem-erro">
                Não foi possível carregar os pacientes. Verifique a conexão com o banco de dados.
            </div>
        <%
            } else if (lista.isEmpty()) {
        %>
            <%-- banco funcionou, mas não há ninguém cadastrado. Oferece botão para cadastrar --%>
            <div class="vazio">
                <p>Nenhum paciente cadastrado ainda.</p>
                <a href="../cadastrar/index.html" class="botao botao-primario">Cadastrar o primeiro paciente</a>
            </div>
        <%
            } else {
        %>
            <%-- há pacientes --%>
            <div class="barra-lista">
                <span class="contagem">
                    <b><%= lista.size() %></b> <%= lista.size() == 1 ? "paciente cadastrado" : "pacientes cadastrados" %>
                </span>
                <a href="../cadastrar/index.html" class="botao botao-primario">+ Novo paciente</a>
            </div>
            <div class="tabela-rolagem">
    <table>
        <tr>
            <th>Id.</th>
            <th>Paciente</th>
            <th>CPF</th>
            <th>Nascimento</th>
            <th>Contato</th>
            <th>Endereço</th>
            <th>Cadastro</th>
            <th>Ações</th>
        </tr>
    <%
        // Percorre a lista: cada volta do for cria uma linha da tabela com um paciente (p)
        for (Pacientes p : lista) {

            // CPF salvo só com números vira 000.000.000-00 na tela
            // matches("\\d{11}") confere se tem exatamente 11 dígitos de número de telefone.
            String cpfExib = p.getCpf() == null ? "" : p.getCpf();
            if (cpfExib.matches("\\d{11}")) {
                cpfExib = cpfExib.substring(0, 3) + "." + cpfExib.substring(3, 6) + "."
                        + cpfExib.substring(6, 9) + "-" + cpfExib.substring(9);
            }
    %>
        <tr>
            <td class="col-id"><%= p.getIdPaciente() %></td>

            <td>
                <span class="linha-principal"><%= p.getNome() %></span>
                <% if (p.getNomeSocial() != null && !p.getNomeSocial().isEmpty()) { %>
                    <span class="linha-secundaria">Nome social: <%= p.getNomeSocial() %></span>
                <% } %>
            </td>

            <td class="nowrap"><%= cpfExib %></td>

            <td class="nowrap">
                <span class="linha-principal"><%= p.getDataNascimento() == null ? "" : fmtData.format(p.getDataNascimento()) %></span>
                <span class="linha-secundaria"><%= p.getSexo() == null ? "" : p.getSexo() %></span>
            </td>

            <td>
                <span class="linha-principal"><%= p.getTelefone() == null ? "" : p.getTelefone() %></span>
                <span class="linha-secundaria"><%= p.getEmail() == null ? "" : p.getEmail() %></span>
            </td>
            
            <td>
                <span class="linha-principal"><%= p.getEndereco() == null ? "" : p.getEndereco() %></span>
                <span class="linha-secundaria"><%= p.getCidade() == null ? "" : p.getCidade() %></span>
            </td>

            <td class="nowrap">
                <% if (p.getDataCadastro() != null) { %>
                    <span class="linha-principal"><%= fmtData.format(p.getDataCadastro()) %></span>
                    <span class="linha-secundaria"><%= fmtHora.format(p.getDataCadastro()) %></span>
                <% } %>
            </td>

            <td class="nowrap">
                <a href="../alterar/pacientes_cons_id.jsp?id_paciente=<%= p.getIdPaciente() %>" class="link-acao">Editar</a>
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