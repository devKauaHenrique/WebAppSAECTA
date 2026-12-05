<%-- 
    Document   : index.jsp (Registrar Consulta)
    Author     : Kauã Henrique
--%>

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
            // O profissional começa preenchido com quem está logado
            Usuarios logado = (Usuarios) session.getAttribute("usuarioLogado");

            // Atendimentos ABERTOS que ainda não têm consulta
            List<Atendimentos> disponiveis = new ConsultasDAO().consultaAtendimentosDisponiveis();
            SimpleDateFormat fmt = new SimpleDateFormat("dd/MM/yyyy HH:mm");

            if (logado == null) {
        %>
            <div class="mensagem mensagem-erro">Faça login antes de registrar uma consulta.</div>
            <div class="acoes"><a href="../../index.jsp" class="botao botao-secundario">Ir para o login</a></div>
        <%
            } else if (disponiveis == null || disponiveis.isEmpty()) {
        %>
            <div class="mensagem mensagem-aviso">Não há atendimentos abertos sem consulta.</div>
            <div class="acoes">
                <a href="../../atendimentos/cadastrar/index.jsp" class="botao botao-primario">Abrir um atendimento</a>
            </div>
        <%
            } else {
        %>
            <form method="post" action="consultas_cad.jsp" class="formulario">

                <div class="grupo grupo-cheio">
                    <label for="atendimento_id">Atendimento <span class="obrigatorio">*</span></label>
                    <select id="atendimento_id" name="atendimento_id" class="campo" required>
                        <option value="">Selecione...</option>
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