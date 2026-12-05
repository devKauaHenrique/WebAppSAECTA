<%-- 
    Document   : atendimentos_cad.jsp
    Created on : 03 de dez. de 2026, 19:39:31
    Author     : Raquel Telles

    Recebe os dados do formulário de abertura de atendimento, grava no banco e mostra o resultado do que foi registrado.
    - só funciona com usuário logado: o responsável pelo atendimento é o usuário da sessão.
    - todo atendimento novo nasce com o status ABERTO.
--%>

<%-- Imports usados nesta página --%>
<%@page import="model.Usuarios"%>
<%@page import="model.Atendimentos"%>
<%@page import="model.DAO.AtendimentosDAO"%>
<%@page import="java.text.SimpleDateFormat"%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <link href="../../styles/style.css" rel="stylesheet">
        <title>SAE-CTA - Abrir Atendimento</title>
    </head>
    <body>
        <div class="container medio">
            <h2>Abrir Atendimento</h2>
        <%
            request.setCharacterEncoding("UTF-8");
            
            // Pega da sessão o usuário que fez login (gravado pelo login_valida.jsp).
            // Se ninguém estiver logado, o resultado é null.
            Usuarios logado = (Usuarios) session.getAttribute("usuarioLogado");

            // Sem login
            if (logado == null) {
                out.println("<br> <b>Faça login antes de abrir um atendimento.</b> ");
            } else {
                 // Cria o objeto Atendimentos com os dados que vieram do formulário.
                Atendimentos atend = new Atendimentos(
                        0,
                        Integer.parseInt(request.getParameter("paciente_id")),  // ID do paciente
                        logado.getIdUsuario(),                                  // Responsável (Usuário da sessão)          
                        request.getParameter("tipo_atendimento"),               // Tipo
                        request.getParameter("motivo"),                         // Motivo
                        "ABERTO",
                        request.getParameter("observacao"),                     // Observação
                        request.getParameter("prioridade"));                    // Prioridade
                        
                // Formato de data
                SimpleDateFormat fmtDataHora = new SimpleDateFormat("dd/MM/yyyy HH:mm:ss");

                // O método cadastrar() executa o INSERT
                AtendimentosDAO atendDAO = new AtendimentosDAO();
                boolean abriu = atendDAO.cadastrar(atend);
                
                // Se gravou, busca o atendimento de volta pelo ID gerado.
                if (abriu) {
                    atend = atendDAO.consultarId(atend.getIdAtendimento());
                }
                
                if (abriu) {
                %>
                    <div class="mensagem mensagem-sucesso">Atendimento aberto com sucesso!</div>
                <%
                    } else {
                %>
                    <div class="mensagem mensagem-erro">Atendimento NÃO aberto!</div>
                <%
                    }
                %>
                
                <<%-- 
                    campo == null ? "—" : campo  significa: se o campo estiver vazio, mostra um traço; senão, mostra o valor.
                --%>
                <dl class="dados">
                    <dt>Paciente:</dt>
                    <dd><%= atend.getNomePaciente()%></dd>

                    <dt>Responsável pelo Atendimento:</dt>
                    <dd><%= logado.getNome()%></dd>

                    <dt>Tipo de Atendimento:</dt>
                    <dd><%= atend.getTipoAtendimento() == null || atend.getTipoAtendimento().isEmpty() ? "—" : atend.getTipoAtendimento() %></dd>

                    <dt>Prioridade:</dt>
                    <dd><%= atend.getPrioridade() == null || atend.getPrioridade().isEmpty() ? "—" : atend.getPrioridade() %></dd>

                    <dt>Motivo:</dt>
                    <dd><%= atend.getMotivo() == null || atend.getMotivo().isEmpty() ? "—" : atend.getMotivo() %></dd>

                    <dt>Observação:</dt>
                    <dd><%= atend.getObservacao() == null ? "—" : atend.getObservacao() %></dd>

                    <%-- A data só aparece se o atendimento foi gravado --%>
                    <% if (abriu && atend.getDataAtendimento() != null) { %>
                    <dt>Data do Atendimento:</dt>
                    <dd><%= fmtDataHora.format(atend.getDataAtendimento()) %></dd>
                    <% } %>
                </dl>
                
            <div class="acoes">
                <a href="index.jsp" class="botao botao-primario">Abrir outro</a>
                <a href="../index.html" class="botao botao-secundario">Menu de Atendimentos</a>
            </div>  
            <%
                } 
            %>
        </div>
    </body>
</html>