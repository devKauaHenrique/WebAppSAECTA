<%-- 
    Document   : atendimentos_cons_id.jsp
    Created on : 03 de dez. de 2026, 20:15:17
    Author     : Raquel Telles

    Busca o atendimento pelo ID e mostra o formulário de edição já preenchido
    com os dados atuais. Em "Salvar alterações", os dados são enviados
    para o atendimentos_alt.jsp, que grava no banco.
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
            // O try/catch protege a página de erros inesperados
            try {
                
                // Lê o ID enviado
                int id = Integer.parseInt(request.getParameter("id_atendimento"));
                // Retorna o objeto preenchido
                Atendimentos atend = new AtendimentosDAO().consultarId(id);
                
                // null = erro de banco; ID 0 =  não encontrou.
                if (atend == null || atend.getIdAtendimento() == 0) {
        %>
            <div class="mensagem mensagem-erro">Atendimento não encontrado.</div>
        <%
                // Atendimentos encerrados não podem ser editados.
                }else if("ENCERRADO".equals(atend.getStatus())) {
        %>
            <div class="mensagem mensagem-erro">Este atendimento já foi encerrado e não pode ser alterado.</div>
        <%  
                // Atendimento existe e está aberto.
                }else{
        %>
            <form method="post" action="atendimentos_alt.jsp" class="formulario">
                <%-- 
                    Campo escondido que leva o ID até a página que salva para saber
                    qual atendimento atualizar. O usuário não vê nem edita este campo.
                --%>
                <input type="hidden" name="id_atendimento" value="<%= atend.getIdAtendimento() %>">

                <%-- Resumo fixo no topo do número do atendimento e nome do paciente --%>
                <p class="formulario-nota">
                    Atendimento nº <b> <%= atend.getIdAtendimento() %> </b> ·
                    Paciente: <b><%= atend.getNomePaciente() %></b>
                </p>

                <%-- 
                    Se o tipo salvo no banco for igual ao da opção, escreve o atributo
                    "selected" e a opção já abre marcada; senão, não escreve nada.
                --%>
                <div class="grupo">
                    <label for="tipo_atendimento">Tipo de atendimento</label>
                    <select id="tipo_atendimento" name="tipo_atendimento" class="campo">
                        <option value="Consulta médica" <%= "Consulta médica".equals(atend.getTipoAtendimento()) ? "selected" : "" %>>Consulta médica</option>
                        <option value="Testagem rápida" <%= "Testagem rápida".equals(atend.getTipoAtendimento()) ? "selected" : "" %>>Testagem rápida</option>
                        <option value="Aconselhamento" <%= "Aconselhamento".equals(atend.getTipoAtendimento()) ? "selected" : "" %>>Aconselhamento</option>
                        <option value="Retirada de resultado" <%= "Retirada de resultado".equals(atend.getTipoAtendimento()) ? "selected" : "" %>>Retirada de resultado</option>
                        <option value="Retorno" <%= "Retorno".equals(atend.getTipoAtendimento()) ? "selected" : "" %>>Retorno</option>
                    </select>
                </div>

                <div class="grupo">
                    <label for="prioridade">Prioridade</label>
                    <select id="prioridade" name="prioridade" class="campo">
                        <option value="BAIXA" <%= "BAIXA".equals(atend.getPrioridade()) ? "selected" : "" %>>Baixa</option>
                        <option value="MEDIA" <%= "MEDIA".equals(atend.getPrioridade()) ? "selected" : "" %>>Média</option>
                        <option value="ALTA" <%= "ALTA".equals(atend.getPrioridade()) ? "selected" : "" %>>Alta</option>
                    </select>
                </div>

                <div class="grupo grupo-cheio">
                    <label for="motivo">Motivo</label>
                    <textarea id="motivo" name="motivo" class="campo" rows="3"><%= atend.getMotivo() == null ? "" : atend.getMotivo() %></textarea>
                </div>

                <div class="grupo grupo-cheio">
                    <label for="observacao">Observação</label>
                    <textarea id="observacao" name="observacao" class="campo" rows="3"><%= atend.getObservacao() == null ? "" : atend.getObservacao() %></textarea>
                </div>

                <div class="acoes">
                    <input type="submit" value="Salvar alterações" class="botao botao-primario">
                    <input type="reset" value="Desfazer" class="botao botao-secundario">
                </div>
            </form>
        <%
            } // Catch = se algo lançar exceção dentro do try: por exemplo, ID vazio ou falha de banco.
            } catch (Exception ex) {
        %>
            <div class="mensagem mensagem-erro">Erro: <%= ex.getMessage() %></div>
        <%
            }
        %>
            <div class="menu-voltar">
                <a href="index.html">← Voltar à pesquisa</a>
            </div>
        </div>
    </body>
</html>