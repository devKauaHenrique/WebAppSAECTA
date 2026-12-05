<%-- 
    Document   : atendimentos_alt.jsp
    Created on : 03 de dez. de 2026, 20:13:43
    Author     : Raquel Telles

    Recebe os dados enviados pelo formulário de edição, grava a alteração
    no banco de dados e mostra o resultado.
--%>

<%-- Import das classes usadas (o model e DAO) --%>
<%@page import="model.Atendimentos"%>
<%@page import="model.DAO.AtendimentosDAO"%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>

<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <link href="../../styles/style.css" rel="stylesheet">
        <title>SAE-CTA - Alterar Atendimento</title>
    </head>
    <body>
        <div class="container medio">
            <h2>Alterar Atendimento</h2>
        <%
            // Define a codificação UTF-8 antes de ler qualquer parâmetro
            request.setCharacterEncoding("UTF-8");
            
            // Lê o ID do atendimento enviado pelo campo do formulário
            // Se o ID não vier ou for inválido, ocorre erro.
            int id = Integer.parseInt(request.getParameter("id_atendimento"));

            // Instância objeto / Entrada de dados dos campos editáveis
            // Cria o objeto Atendimentos com os dados que vieram do formulário.
            Atendimentos atend = new Atendimentos(
                    id, // ID do atendimento que vai ser alterado
                    0,  // ID do Paciente
                    0,  // ID do Usuário
                    request.getParameter("tipo_atendimento"), // Novo tipo de atendimento
                    request.getParameter("motivo"),           // Novo motivo
                    "ABERTO",                                 // Novo status
                    request.getParameter("observacao"),       // Nova observação
                    request.getParameter("prioridade"));      // Nova prioridade
            
            // Chama o método alterar() que executa o UPDATE.
            AtendimentosDAO atendDAO = new AtendimentosDAO();

            boolean alterou = atendDAO.alterar(atend);

            // IF e ELSE que confere se o atendimento foi alterado ou não
            if(alterou){
        %>
            <div class="mensagem mensagem-sucesso"> Atendimento alterado com sucesso! </div>
        <%
            } else {
        %>
            <div class="mensagem mensagem-erro">
                Erro ao alterar o atendimento. 
                O atendimento pode estar encerrado ou o ID não existe.
            </div>
        <%
            }
        %>
            // Lista com os valores que o usuário alterer.
            <dl class="dados">
                <dt>ID do Atendimento:</dt>
                <dd><%= atend.getIdAtendimento() %></dd>

                <dt>Tipo de Atendimento:</dt>
                <dd><%= atend.getTipoAtendimento() == null ? "—" : atend.getTipoAtendimento() %></dd> //se o campo estiver vazio (null), mostra um traço; senão, mostra o valor.

                <dt>Motivo:</dt> 
                <dd><%= atend.getMotivo() == null ? "—" : atend.getMotivo() %></dd> //se o campo estiver vazio (null), mostra um traço; senão, mostra o valor.

                <dt>Observação:</dt>
                <dd><%= atend.getObservacao() == null ? "—" : atend.getObservacao() %></dd> //se o campo estiver vazio (null), mostra um traço; senão, mostra o valor.

                <dt>Prioridade:</dt>
                <dd><%= atend.getPrioridade() == null ? "—" : atend.getPrioridade() %></dd> //se o campo estiver vazio (null), mostra um traço; senão, mostra o valor.
            </dl>

            // Botões
            <div class="acoes">
            <% if(alterou){ %>
                <%-- Sucesso: volta à tela de busca por ID --%>
                <a href="index.html" class="botao botao-primario"> Alterar outro atendimento </a>
                <a href="../index.html" class="botao botao-secundario"> Menu de Atendimentos </a>
            <% } else { %>
                <%-- Erro: history.back() volta à página anterior (o formulário já preenchido) --%> 
                <a href="javascript:history.back()" class="botao botao-primario"> Voltar e corrigir </a>
                <a href="../index.html" class="botao botao-secundario"> Menu de Atendimentos </a>
            <% } %>
            </div>
        </div>
    </body>
</html>