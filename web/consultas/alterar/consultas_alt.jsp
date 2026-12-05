<%-- 
    Document   : consultas_cons_id.jsp
    Created on : 04 de dez. de 2026, 23:08:21
    Author     : Abner Ferreira

    Recebe os dados enviados pelo formulário de edição da consulta, grava a
    alteração no banco de dados e mostra o resultado.
--%>

<%-- Import das classes usadas --%>
<%@page import="java.text.SimpleDateFormat"%>
<%@page import="java.util.Date"%>
<%@page import="model.Consultas"%>
<%@page import="model.DAO.ConsultasDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%!
    // Campo vazio aparece como "—".
    private String texto(String s) {
        // Se o campo estiver vazio (null ou só espaços), devolve um traço
        if (s == null || s.trim().isEmpty()) {
            return "—";
        }
        // Troca os caracteres especiais do HTML por códigos seguros.
        return s.replace("&", "&amp;")
                .replace("<", "&lt;")
                .replace(">", "&gt;")
                .replace("\"", "&quot;")
                .replace("'", "&#39;")
                .replace("\r\n", "<br>")
                .replace("\n", "<br>");
    }
%>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <link href="../../styles/style.css" rel="stylesheet">
        <title>SAE-CTA - Alterar Consulta</title>
    </head>
    <body>
        <div class="container medio">
            <h2>Alterar Consulta</h2>

        <%
            request.setCharacterEncoding("UTF-8");

            // Entrada: lê os campos de texto enviados pelo formulário.
            String sintomas       = request.getParameter("sintomas");
            String diagnostico    = request.getParameter("diagnostico");
            String encaminhamento = request.getParameter("encaminhamento");
            String medicamentos   = request.getParameter("medicamentos");
            String observacoes    = request.getParameter("observacoes");
            String profissional   = request.getParameter("profissional");

            // Data de retorno (yyyy-MM-dd vem do input type="date").
            // Se não vier nada, o retorno fica null (consulta sem retorno marcado).
            Date retorno = null;
            String retornoStr = request.getParameter("retorno");
            if (retornoStr != null && !retornoStr.trim().isEmpty()) {
                try {
                    // Converte o texto em data
                    retorno = java.sql.Date.valueOf(retornoStr.trim());
                } catch (IllegalArgumentException e) {
                    System.out.println("Erro na data de retorno: " + e);
                }
            }

            // Começa como "não alterou"; só vira true se o banco confirmar.
            // idConsulta começa em 0 para a tela mostrar um traço se o ID for inválido.
            boolean alterou = false;
            int idConsulta = 0;
            try {
                // Lê o ID da consulta
                idConsulta = Integer.parseInt(request.getParameter("id_consulta"));

                // Instância objeto: cria a Consulta com os dados do formulário
                Consultas cons = new Consultas(
                        idConsulta,
                        0,          
                        sintomas,
                        diagnostico,
                        encaminhamento,
                        medicamentos,
                        observacoes,
                        retorno,
                        profissional);

                // Chama o método alterar() que executa o UPDATE.
                ConsultasDAO consDAO = new ConsultasDAO();
                alterou = consDAO.alterar(cons);

            } catch (NumberFormatException e) {
                // ID inválido: não derruba a página
                System.out.println("ID da consulta inválido: " + e);
            }

            // IF e ELSE que confere se a consulta foi alterada ou não.
            if (alterou) {
        %>
            <div class="mensagem mensagem-sucesso">Consulta atualizada com sucesso!</div>
        <%
            } else {
        %>
            <div class="mensagem mensagem-erro">
                Consulta não atualizada. O atendimento pode estar encerrado ou o ID da consulta não existe.
            </div>
        <%
            }
        %>

            <%-- 
                Lista com os valores que o usuário preencheu. Os textos passam pelo
                método texto().
            --%>
            <dl class="dados">
                <dt>ID da consulta</dt>
                <dd><%= idConsulta == 0 ? "—" : String.valueOf(idConsulta) %></dd>

                <dt>Sintomas</dt>
                <dd><%= texto(sintomas) %></dd>

                <dt>Diagnóstico</dt>
                <dd><%= texto(diagnostico) %></dd>

                <dt>Encaminhamento</dt>
                <dd><%= texto(encaminhamento) %></dd>

                <dt>Medicamentos</dt>
                <dd><%= texto(medicamentos) %></dd>

                <dt>Observações</dt>
                <dd><%= texto(observacoes) %></dd>

                <%-- A data é mostrada no formato dd/MM/yyyy; sem retorno, mostra um traço --%>
                <dt>Retorno</dt>
                <dd><%= retorno == null ? "—" : new SimpleDateFormat("dd/MM/yyyy").format(retorno) %></dd>

                <dt>Profissional</dt>
                <dd><%= texto(profissional) %></dd>
            </dl>

            <div class="acoes">
            <% if (alterou) { %>
                <a href="index.html" class="botao botao-primario">Alterar outra consulta</a>
                <a href="../index.html" class="botao botao-secundario">Menu de Consultas</a>
            <% } else { %>
                <a href="javascript:history.back()" class="botao botao-primario">Voltar e corrigir</a>
                <a href="../index.html" class="botao botao-secundario">Menu de Consultas</a>
            <% } %>
            </div>
        </div>
    </body>
</html>