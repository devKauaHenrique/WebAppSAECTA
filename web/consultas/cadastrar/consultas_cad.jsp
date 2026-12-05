<%-- 
    Document   : index.jsp
    Created on : 04 de dez. de 2026, 23:17:46
    Author     : Abner Ferreira

    Recebe os dados do formulário de registro de consulta, grava no banco 
    e mostra o resultado com um resumo do que foi registrado.

    - cada atendimento tem no máximo UMA consulta,
      por isso o cadastro falha se o atendimento escolhido já tiver uma consulta;
--%>

<%-- Imports usados nesta página --%>
<%@page import="java.text.SimpleDateFormat"%>
<%@page import="model.Consultas"%>
<%@page import="model.DAO.ConsultasDAO"%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <link href="../../styles/style.css" rel="stylesheet">
        <title>SAE-CTA - Registrar Consulta</title>
    </head>
    <body>
        <div class="container medio">
            <h2>Registrar Consulta</h2>
        <%
            request.setCharacterEncoding("UTF-8");

            // Data de retorno é opcional: campo vazio vira null (consulta sem retorno marcado)
            String retornoStr = request.getParameter("retorno");
            java.util.Date retorno = null;
            if (retornoStr != null && !retornoStr.trim().isEmpty()) {
                // Converte o texto vindo do input type="date" em data
                retorno = java.sql.Date.valueOf(retornoStr); // formato yyyy-MM-dd
            }

            // Instância objeto: cria a Consulta com os dados que vieram do formulário.
            Consultas cons = new Consultas(
                    0,                                                         
                    Integer.parseInt(request.getParameter("atendimento_id")),  // ID do atendimento escolhido
                    request.getParameter("sintomas"),
                    request.getParameter("diagnostico"),
                    request.getParameter("encaminhamento"),
                    request.getParameter("medicamentos"),
                    request.getParameter("observacoes"),
                    retorno,                                                  
                    request.getParameter("profissional"));

            // O método cadastrar() executa o INSERT.
            ConsultasDAO consDAO = new ConsultasDAO();
            boolean registrou = consDAO.cadastrar(cons);

            // Se gravou, mostra a confirmação com o resumo
            if (registrou) {
                // Busca de novo para trazer o nome do paciente (JOIN).
                cons = consDAO.consultarId(cons.getIdConsulta());
                SimpleDateFormat fmtData = new SimpleDateFormat("dd/MM/yyyy");
        %>
            <div class="mensagem mensagem-sucesso">Consulta registrada com sucesso!</div>
            
            <dl class="dados">
                <dt>Paciente:</dt>
                <dd><%= cons.getNomePaciente() %></dd>

                <dt>Atendimento:</dt>
                <dd>Nº <%= cons.getAtendimentoId() %></dd>

                <dt>Diagnóstico:</dt>
                <dd><%= cons.getDiagnostico() == null || cons.getDiagnostico().isEmpty() ? "—" : cons.getDiagnostico() %></dd>

                <dt>Retorno:</dt>
                <dd><%= cons.getRetorno() == null ? "—" : fmtData.format(cons.getRetorno()) %></dd>

                <dt>Profissional:</dt>
                <dd><%= cons.getProfissional() == null || cons.getProfissional().isEmpty() ? "—" : cons.getProfissional() %></dd>
            </dl>
        <%
            } else {
        %>
            <div class="mensagem mensagem-erro">
                Consulta NÃO registrada. Este atendimento pode já ter uma consulta.
            </div>
        <%
            }
        %>
            <div class="acoes">
                <a href="index.jsp" class="botao botao-primario">Registrar outra</a>
                <a href="../index.html" class="botao botao-secundario">Menu de Consultas</a>
            </div>
        </div>
    </body>
</html>