<%-- 
    Document   : pacientes_alt.jsp
    Created on : 30 de nov. de 2026, 15:20:05
    Author     : Kauê Lauredo

    Recebe os dados enviados pelo formulário de edição, grava a alteração
    no banco de dados e mostra o resultado.
--%>

<%-- Import das classes usadas --%>
<%@page import="model.Pacientes"%>
<%@page import="model.DAO.PacientesDAO"%>
<%@page import="java.util.Date"%>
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
        request.setCharacterEncoding("UTF-8");

        // Lê o CPF enviado pelo formulário.
        // Se o campo vier vazio, troca por NULL para gravar NULL no banco
        String cpf = request.getParameter("cpf");
        if (cpf != null && cpf.trim().isEmpty()) {
            cpf = null;
        }

        // Lê o ID do paciente enviado pelo campo do formulário.
        // Se o ID não vier ou for inválido, ocorre erro.
        int id = Integer.parseInt(request.getParameter("id_paciente"));

        // Converte a data de nascimento de texto para Date.
        Date dataNascimento = null;
        String data = request.getParameter("dataNascimento");
        if (data != null && !data.isEmpty()) {
            try {
                dataNascimento = new SimpleDateFormat("yyyy-MM-dd").parse(data);
            } catch (Exception e) {
                // Se a data for inválida, mostra o erro no console e segue com null
                System.out.println("Erro na data: " + e);
            }
        }

        // Instância objeto / Entrada de dados dos campos editáveis
        // Cria o objeto Pacientes com os dados que vieram do formulário.
        Pacientes pac = new Pacientes(
                id,                                    // ID do paciente que vai ser alterado
                request.getParameter("nome"),          // Novo nome
                request.getParameter("nomeSocial"),    // Novo nome social
                cpf,                                   // Novo CPF 
                dataNascimento,                        // Nova data de nascimento
                request.getParameter("sexo"),          // Novo sexo
                request.getParameter("telefone"),      // Novo telefone
                request.getParameter("email"),         // Novo e-mail
                request.getParameter("endereco"),      // Novo endereço
                request.getParameter("cidade")         // Nova cidade
        );

        // Chama o método alterar() que executa o UPDATE.
        PacientesDAO pacDAO = new PacientesDAO();
        boolean alterou = pacDAO.alterar(pac);

        // Formatador usado para mostrar a data como dia/mês/ano na tela
        SimpleDateFormat fmtData = new SimpleDateFormat("dd/MM/yyyy");

        // IF e ELSE que confere se o paciente foi alterado ou não
        if (alterou) {
        %>
            <div class="mensagem mensagem-sucesso">Paciente alterado com sucesso!</div>
        <%
        } else {
        %>
            <div class="mensagem mensagem-erro">Erro ao alterar o paciente. Confira os dados e tente novamente.</div>
        <%
        }
        %>
            <%-- Lista com os valores que o usuário alterou. --%>
            <%-- Nos campos opcionais: se estiver vazio (null), mostra um traço; senão, mostra o valor. --%>
            <dl class="dados">
                <dt>ID</dt>
                <dd><%= pac.getIdPaciente() %></dd>

                <dt>Nome</dt>
                <dd><%= pac.getNome() %></dd>

                <dt>Nome social</dt>
                <dd><%= pac.getNomeSocial() == null ? "—" : pac.getNomeSocial() %></dd>

                <dt>CPF</dt>
                <dd><%= pac.getCpf() == null ? "—" : pac.getCpf() %></dd>

                <dt>Nascimento</dt>
                <dd><%= pac.getDataNascimento() == null ? "—" : fmtData.format(pac.getDataNascimento()) %></dd>

                <dt>Sexo</dt>
                <dd><%= pac.getSexo() %></dd>

                <dt>Telefone</dt>
                <dd><%= pac.getTelefone() == null ? "—" : pac.getTelefone() %></dd>

                <dt>E-mail</dt>
                <dd><%= pac.getEmail() == null ? "—" : pac.getEmail() %></dd>

                <dt>Endereço</dt>
                <dd><%= pac.getEndereco() == null ? "—" : pac.getEndereco() %></dd>

                <dt>Cidade</dt>
                <dd><%= pac.getCidade() == null ? "—" : pac.getCidade() %></dd>
            </dl>

            <div class="acoes">
                <a href="index.html" class="botao botao-primario">Alterar outro paciente</a>
                <a href="../index.html" class="botao botao-secundario">Menu de Pacientes</a>
            </div>
        </div>
    </body>
</html>