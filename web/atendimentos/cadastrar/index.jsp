<%-- 
    Document   : index.jsp
    Created on : 04 de dez. de 2026, 23:13:24
    Author     : Abner Ferreira

    Mostra o formulário para registrar uma nova consulta.
    - Só quem está logado pode registrar consulta.
    - Cada atendimento tem no máximo UMA consulta: por isso a lista só mostra
      atendimentos ABERTOS que ainda não têm consulta;
    - Ao clicar em "Registrar consulta", os dados vão para o consultas_cad.jsp,
--%>

<%-- Imports das classes usadas nesta página --%>
<%@page import="java.text.SimpleDateFormat"%>
<%@page import="java.util.List"%>
<%@page import="model.Usuarios"%>
<%@page import="model.Atendimentos"%>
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
            // O profissional começa preenchido com quem está logado.
            // Pega da sessão o usuário que fez login (gravado pelo login_valida.jsp).
            // Se ninguém estiver logado, o resultado é null.
            Usuarios logado = (Usuarios) session.getAttribute("usuarioLogado");
            
            // O resultado é null se o banco deu erro.
            List<Atendimentos> disponiveis = new ConsultasDAO().consultaAtendimentosDisponiveis();

            // Formato de data e hora usado no texto de cada opção da lista
            SimpleDateFormat fmt = new SimpleDateFormat("dd/MM/yyyy HH:mm");

            // Ninguém logado não deixa registrar consulta.
            if (logado == null) {
        %>
            <div class="mensagem mensagem-erro">Faça login antes de registrar uma consulta.</div>
            <div class="acoes"><a href="../../index.jsp" class="botao botao-secundario">Ir para o login</a></div>
        <%
            // Sem atendimento disponível não há para quem registrar consulta.
            // A lista é null quando o banco falhou, ou vazia quando não há atendimentos.
            } else if (disponiveis == null || disponiveis.isEmpty()) {
        %>
            <div class="mensagem mensagem-aviso">Não há atendimentos abertos sem consulta.</div>
            <div class="acoes">
                <a href="../../atendimentos/cadastrar/index.jsp" class="botao botao-primario">Abrir um atendimento</a>
            </div>
        <%
            // Usuário logado e existe ao menos um atendimento disponível.
            } else {
        %>
            <form method="post" action="consultas_cad.jsp" class="formulario">

                <%-- 
                    A lista é montada pelo for logo abaixo, uma opção por atendimento.
                --%>
                <div class="grupo grupo-cheio">
                    <label for="atendimento_id">Atendimento <span class="obrigatorio">*</span></label>
                    <select id="atendimento_id" name="atendimento_id" class="campo" required>
                        <option value="">Selecione...</option>
                        <%-- Repete o bloco para cada atendimento disponível --%>
                        <% for (Atendimentos a : disponiveis) { %>
                            <option value="<%= a.getIdAtendimento() %>">
                                Nº <%= a.getIdAtendimento() %> - <%= a.getNomePaciente() %>
                                (<%= a.getTipoAtendimento() == null ? "—" : a.getTipoAtendimento() %>,
                                <%= fmt.format(a.getDataAtendimento()) %>)
                            </option>
                        <% } %>
                    </select>
                </div>

                <div class="grupo grupo-cheio">
                    <label for="sintomas">Sintomas</label>
                    <textarea id="sintomas" name="sintomas" class="campo" rows="3"></textarea>
                </div>

                <div class="grupo grupo-cheio">
                    <label for="diagnostico">Diagnóstico</label>
                    <textarea id="diagnostico" name="diagnostico" class="campo" rows="3"></textarea>
                </div>

                <div class="grupo grupo-cheio">
                    <label for="encaminhamento">Encaminhamento</label>
                    <textarea id="encaminhamento" name="encaminhamento" class="campo" rows="2"></textarea>
                </div>

                <div class="grupo grupo-cheio">
                    <label for="medicamentos">Medicamentos</label>
                    <textarea id="medicamentos" name="medicamentos" class="campo" rows="2"></textarea>
                </div>

                <div class="grupo grupo-cheio">
                    <label for="observacoes">Observações</label>
                    <textarea id="observacoes" name="observacoes" class="campo" rows="2"></textarea>
                </div>

                <div class="grupo">
                    <label for="retorno">Data de retorno</label>
                    <input type="date" id="retorno" name="retorno" class="campo">
                </div>

                <%-- 
                    PROFISSIONAL
                    Vem preenchido com o nome de quem está logado, mas pode ser
                    alterado (por exemplo, se outra pessoa realizou a consulta).
                --%>
                <div class="grupo">
                    <label for="profissional">Profissional</label>
                    <input type="text" id="profissional" name="profissional" class="campo" maxlength="100"
                           value="<%= logado.getNome() %>">
                </div>

                <p class="formulario-nota"><span class="obrigatorio">*</span> Campo obrigatório</p>

                <div class="acoes">
                    <input type="submit" value="Registrar consulta" class="botao botao-primario">
                    <input type="reset" value="Limpar" class="botao botao-secundario">
                </div>
            </form>
        <%
            } 
        %>
            <div class="menu-voltar"><a href="../index.html">← Voltar ao menu</a></div>
        </div>
    </body>
</html>