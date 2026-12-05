<%-- 
    Document   : index.jsp
    Created on : 03 de dez. de 2026, 19:34:35
    Author     : Raquel Telles

    Mostra o formulário para abrir um novo atendimento.
    - Só quem está logado pode abrir atendimento (o responsável é o usuário da sessão);
    - É preciso existir pelo menos um paciente cadastrado;
    - Ao clicar em "Abrir atendimento", os dados vão para o atendimentos_cad.jsp,
      que grava no banco.

    A página é JSP e não HTML porque a lista de pacientes vem do banco de dados.
--%>

<%-- Imports das classes usadas nesta página --%>
<%@page import="java.util.List"%>
<%@page import="model.Usuarios"%>
<%@page import="model.Pacientes"%>
<%@page import="model.DAO.PacientesDAO"%>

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
            // Quem está logado será o responsável pelo atendimento.
            // Pega da sessão o usuário que fez login (gravado pelo login_valida.jsp).
            // Se ninguém estiver logado, o resultado é null.
            Usuarios logado = (Usuarios) session.getAttribute("usuarioLogado");

            // Pacientes para o <select>.
            // Busca todos os pacientes no banco para montar a lista de seleção.
            // O resultado é null se o banco deu erro.
            List<Pacientes> pacientes = new PacientesDAO().consultaGeral();

            // Ninguém logado não deixa abrir atendimento.
            if (logado == null) {
        %>
            <div class="mensagem mensagem-erro">Faça login antes de abrir um atendimento.</div>
            <div class="acoes"><a href="../../index.jsp" class="botao botao-secundario">Ir para o login</a></div>
        <%
            // Sem pacientes cadastrados não há quem atender.
            // A lista é null quando o banco falhou, ou vazia quando não há pacientes.
            } else if (pacientes == null || pacientes.isEmpty()) {
        %>
            <div class="mensagem mensagem-erro">Cadastre ao menos um paciente antes de abrir um atendimento.</div>
        <%
            // Usuário logado e existe ao menos um paciente.
            } else {
        %>
            <form method="post" action="atendimentos_cad.jsp" class="formulario">

                <%-- 
                    PACIENTE
                    A lista é montada pelo for logo abaixo, uma opção por paciente.
                    O texto da opção é o nome; o value é o ID, que é o que vai para o banco.
                --%>
                <div class="grupo grupo-cheio">
                    <label for="paciente_id">Paciente <span class="obrigatorio">*</span></label>
                    <select id="paciente_id" name="paciente_id" class="campo" required>
                        <option value="">Selecione...</option>
                        <%-- Repete o bloco para cada paciente da lista --%>
                        <% for (int i = 0; i <= pacientes.size() - 1; i++) { %>
                            <option value="<%= pacientes.get(i).getIdPaciente() %>">
                                <%= pacientes.get(i).getNome() %>
                            </option>
                        <% } %>
                    </select>
                </div>

                <%-- 
                    TIPO DE ATENDIMENTO
                    O value é o texto gravado no banco. Estas opções precisam ser as
                    mesmas do formulário de alterar (atendimentos_cons_id.jsp).
                --%>
                <div class="grupo">
                    <label for="tipo_atendimento">Tipo de atendimento</label>
                    <select id="tipo_atendimento" name="tipo_atendimento" class="campo">
                        <option value="Consulta médica">Consulta médica</option>
                        <option value="Testagem rápida">Testagem rápida</option>
                        <option value="Aconselhamento">Aconselhamento</option>
                        <option value="Retirada de resultado">Retirada de resultado</option>
                        <option value="Retorno">Retorno</option>
                    </select>
                </div>

                <%-- 
                    PRIORIDADE
                    O value é o código gravado no banco; o texto é o que o usuário lê.
                    O atributo selected deixa Média marcada por padrão.
                --%>
                <div class="grupo">
                    <label for="prioridade">Prioridade</label>
                    <select id="prioridade" name="prioridade" class="campo">
                        <option value="BAIXA">Baixa</option>
                        <option value="MEDIA" selected>Média</option>
                        <option value="ALTA">Alta</option>
                    </select>
                </div>

                <%-- MOTIVO (texto longo, linha inteira) --%>
                <div class="grupo grupo-cheio">
                    <label for="motivo">Motivo</label>
                    <textarea id="motivo" name="motivo" class="campo" rows="3"></textarea>
                </div>

                <%-- OBSERVAÇÃO (mesma lógica do motivo) --%>
                <div class="grupo grupo-cheio">
                    <label for="observacao">Observação</label>
                    <textarea id="observacao" name="observacao" class="campo" rows="3"></textarea>
                </div>

                <%-- 
                    RESPONSÁVEL (somente informação, não é um campo do formulário)
                    Mostra o nome de quem está logado. O ID dele NÃO é enviado por
                    aqui: o atendimentos_cad.jsp lê da sessão.
                --%>
                <p class="formulario-nota">
                    Responsável pelo atendimento: <b><%= logado.getNome() %></b>
                </p>

                <%-- 
                    BOTÕES
                    submit envia o formulário para o atendimentos_cad.jsp.
                    reset limpa tudo o que foi digitado.
                --%>
                <div class="acoes">
                    <input type="submit" value="Abrir atendimento" class="botao botao-primario">
                    <input type="reset" value="Limpar" class="botao botao-secundario">
                </div>
            </form>
        <%
            } // fim do else (formulário)
        %>
            <%-- Link para voltar ao menu de Atendimentos --%>
            <div class="menu-voltar">
                <a href="../index.html">← Voltar ao menu</a>
            </div>
        </div>
    </body>
</html>