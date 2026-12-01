<%-- 
    Document   : usuarios_cons_id
    Created on : 30 de nov. de 2026, 17:21:46
    Author     : Kauã Henrique
--%>

<%@page import="model.Pacientes"%>
<%@page import="model.DAO.PacientesDAO"%>
<%@page import="java.text.SimpleDateFormat"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link href="../../styles/style.css" rel="stylesheet">
        <title>SAE-CTA - Alterar Paciente</title>
    </head>
    <body>
        <h2>Controle de Pacientes (ALTERAR)</h2>
        
        <%
            try {
            int id = Integer.parseInt(request.getParameter("id_paciente"));

            PacientesDAO pacDAO = new PacientesDAO();
            Pacientes pac = pacDAO.consultarId(id);

            // Verifica se encontrou o usuário
            if (pac == null || pac.getIdPaciente() == 0) {
        %>
        
        <h3>Paciente não encontrado!</h3>
        <p><a href="index.html">Pesquisar novamente</a></p>

        <%
            } else {
                String nascimento = pac.getDataNascimento() == null ? ""
                        : new SimpleDateFormat("yyyy-MM-dd").format(pac.getDataNascimento());
                String cadastro = pac.getDataCadastro() == null ? ""
                        : new SimpleDateFormat("dd/MM/yyyy HH:mm:ss").format(pac.getDataCadastro());
        %>

        <form method="post" action="pacientes_alt.jsp">
            <!-- ID escondido para o UPDATE -->
            <input type="hidden" name="id_paciente" value="<%= pac.getIdPaciente() %>">
            <p> Nome:
                <input type="text" name="nome" value="<%= pac.getNome() %>" required>
            </p>
            
            <p> Nome Social:
                <input type="text" name="nomeSocial" value="<%= pac.getNomeSocial() %>">
            </p>

            <p> CPF:
                <input type="text" name="cpf" value="<%= pac.getCpf() == null ? "" : pac.getCpf() %>">
            </p>
            
            <p> Data de Nascimento:
                <input type="date" name="dataNascimento" value="<%= nascimento %>">
            </p>
            
            <p> Sexo:
                <select name="sexo">
                    <option value="MASCULINO" <%= "MASCULINO".equals(pac.getSexo()) ? "selected" : "" %>> Masculino </option>
                    <option value="FEMININO" <%= "FEMININO".equals(pac.getSexo()) ? "selected" : "" %>> Feminino </option>
                    <option value="OUTRO" <%= "OUTRO".equals(pac.getSexo()) ? "selected" : "" %>> Outro </option>
                </select>
            </p>
            
            <p> Telefone:
                <input type="text" name="telefone" value="<%= pac.getTelefone() == null ? "" : pac.getTelefone() %>">
            </p>

            <p> E-mail:
                <input type="email" name="email" value="<%= pac.getEmail() == null ? "" : pac.getEmail() %>">
            </p>

            <p> Endereço:
                <input type="text" name="endereco" value="<%= pac.getEndereco() == null ? "" : pac.getEndereco() %>">
            </p>

            <p> Cidade:
                <input type="text" name="cidade" value="<%= pac.getCidade() == null ? "" : pac.getCidade() %>">
            </p>

            <p> Data do Cadastro: <b><%= cadastro %></b> </p>

            <p>
                <input type="submit" value="Salvar Alterações">
                <input type="reset" value="Limpar">
            </p>
        </form>

        <%
            }

        } catch(Exception ex) {
            out.println("<h3>Erro: " + ex + "</h3>");
        }
        %>

        <p>
            <a href="index.html">Voltar</a>
        </p>
    </body>
</html>
