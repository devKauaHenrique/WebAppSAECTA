<%-- 
    Document   : pacientes_cons_id.jsp
    Created on : 30 de nov. de 2026, 15:20:05
    Author     : Kauê Lauredo

    Recebe o ID digitado na tela de busca, consulta o paciente no banco de dados
    e mostra um formulário já preenchido com os dados atuais para o usuário editar.
    Ao salvar, os dados são enviados para o pacientes_alt.jsp.
--%>

<%-- Import das classes usadas --%>
<%@page import="model.Pacientes"%>
<%@page import="model.DAO.PacientesDAO"%>
<%@page import="java.text.SimpleDateFormat"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <link href="../../styles/style.css" rel="stylesheet">
        <title>SAE-CTA - Alterar Paciente</title>
    </head>
    <body>
        <div class="container medio">
            <h2>Alterar Paciente</h2>

        <%
            // O try/catch captura qualquer erro (ex.: ID vazio ou inválido)
            try {
            // Lê o ID enviado pelo formulário da tela de busca
            // Se o ID não vier ou for inválido, ocorre erro e cai no catch.
            int id = Integer.parseInt(request.getParameter("id_paciente"));

            // Chama o método consultarId() que executa o SELECT do paciente.
            PacientesDAO pacDAO = new PacientesDAO();
            Pacientes pac = pacDAO.consultarId(id);

            // IF e ELSE que confere se o paciente foi encontrado ou não
            if (pac == null || pac.getIdPaciente() == 0) {
        %>

            <div class="mensagem mensagem-erro">Paciente não encontrado.</div>
            <div class="acoes">
                <a href="index.html" class="botao botao-secundario">Pesquisar novamente</a>
            </div>

        <%
            } else {
                // Se for null, usa texto vazio para o campo ficar em branco.
                String nascimento = pac.getDataNascimento() == null ? ""
                        : new SimpleDateFormat("yyyy-MM-dd").format(pac.getDataNascimento());

                // Formata a data de cadastro como dia/mês/ano hora:minuto:segundo
                String cadastro = pac.getDataCadastro() == null ? ""
                        : new SimpleDateFormat("dd/MM/yyyy HH:mm:ss").format(pac.getDataCadastro());
        %>

            <form method="post" action="pacientes_alt.jsp" class="formulario">
                <input type="hidden" name="id_paciente" value="<%= pac.getIdPaciente() %>">

                <div class="grupo grupo-cheio">
                    <%-- required: o nome é obrigatório; maxlength limita o tamanho do texto --%>
                    <label for="nome">Nome <span class="obrigatorio">*</span></label>
                    <input type="text" id="nome" name="nome" class="campo" maxlength="100"
                           value="<%= pac.getNome() %>" required>
                </div>

                <div class="grupo grupo-cheio">
                    <%-- Nos campos opcionais: se o valor for null, deixa o campo vazio (em vez de mostrar "null") --%>
                    <label for="nomeSocial">Nome social</label>
                    <input type="text" id="nomeSocial" name="nomeSocial" class="campo" maxlength="100"
                           value="<%= pac.getNomeSocial() == null ? "" : pac.getNomeSocial() %>">
                </div>

                <div class="grupo">
                    <label for="cpf">CPF</label>
                    <input type="text" id="cpf" name="cpf" class="campo" maxlength="14"
                           value="<%= pac.getCpf() == null ? "" : pac.getCpf() %>">
                </div>

                <div class="grupo">
                    <label for="dataNascimento">Data de nascimento</label>
                    <input type="date" id="dataNascimento" name="dataNascimento" class="campo campo-data"
                           value="<%= nascimento %>">
                </div>

                <div class="grupo">
                    <label for="sexo">Sexo</label>
                    <select id="sexo" name="sexo" class="campo">
                        <%-- Compara o sexo salvo no banco com cada opção.
                             Se for igual, escreve "selected" para a opção já vir marcada.
                             O equalsIgnoreCase ignora maiúsculas/minúsculas e não dá erro se for null. --%>
                        <option value="MASCULINO" <%= "MASCULINO".equalsIgnoreCase(pac.getSexo()) ? "selected" : "" %>>Masculino</option>
                        <option value="FEMININO" <%= "FEMININO".equalsIgnoreCase(pac.getSexo()) ? "selected" : "" %>>Feminino</option>
                        <option value="OUTRO" <%= "OUTRO".equalsIgnoreCase(pac.getSexo()) ? "selected" : "" %>>Outro</option>
                    </select>
                </div>

                <div class="grupo">
                    <label for="telefone">Telefone</label>
                    <input type="tel" id="telefone" name="telefone" class="campo" maxlength="20"
                           value="<%= pac.getTelefone() == null ? "" : pac.getTelefone() %>">
                </div>

                <div class="grupo grupo-cheio">
                    <label for="email">E-mail</label>
                    <input type="email" id="email" name="email" class="campo" maxlength="100"
                           value="<%= pac.getEmail() == null ? "" : pac.getEmail() %>">
                </div>

                <div class="grupo grupo-cheio">
                    <label for="endereco">Endereço</label>
                    <input type="text" id="endereco" name="endereco" class="campo" maxlength="150"
                           value="<%= pac.getEndereco() == null ? "" : pac.getEndereco() %>">
                </div>

                <div class="grupo grupo-cheio">
                    <label for="cidade">Cidade</label>
                    <input type="text" id="cidade" name="cidade" class="campo" maxlength="100"
                           value="<%= pac.getCidade() == null ? "" : pac.getCidade() %>">
                </div>

                <p class="formulario-nota">
                    Paciente nº <b><%= pac.getIdPaciente() %></b> · cadastrado em <b><%= cadastro %></b>
                </p>

                <div class="acoes">
                    <input type="submit" value="Salvar alterações" class="botao botao-primario">
                    <input type="reset" value="Desfazer" class="botao botao-secundario">
                </div>
            </form>

        <%
            }

        } catch(Exception ex) {
            // Qualquer erro (ID inválido, falha no banco etc.) mostra a mensagem na tela
        %>
            <div class="mensagem mensagem-erro">Erro: <%= ex %></div>
        <%
        }
        %>
            <div class="menu-voltar">
                <a href="index.html">← Voltar à pesquisa</a>
            </div>
        </div>
    </body>
</html>