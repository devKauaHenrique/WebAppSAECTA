<%-- 
    Document   : index.jsp
    Created on : 05 de dez. de 2026, 10:34:19
    Author     : Pedro Paulo
--%>

<%@page import="java.text.SimpleDateFormat"%>
<%@page import="java.util.List"%>
<%@page import="model.Usuarios"%>
<%@page import="model.Atendimentos"%>
<%@page import="model.DAO.ExamesDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <link href="../../styles/style.css" rel="stylesheet">
        <title>SAE-CTA - Solicitar Exame</title>
    </head>
    <body>
        <div class="container medio">
            <h2>Solicitar Exame</h2>
        <%
            // O profissional solicitante começa preenchido com quem está logado
            Usuarios logado = (Usuarios) session.getAttribute("usuarioLogado");

            // Atendimentos ABERTOS (um atendimento pode ter VÁRIOS exames)
            List<Atendimentos> abertos = new ExamesDAO().consultaAtendimentosAbertos();
            SimpleDateFormat fmt = new SimpleDateFormat("dd/MM/yyyy HH:mm");

            if (logado == null) {
        %>
            <div class="mensagem mensagem-erro">Faça login antes de solicitar um exame.</div>
            <div class="acoes">
                <a href="../../index.jsp" class="botao botao-secundario">Ir para o login</a>
            </div>
        <%
            } else if (abertos == null || abertos.isEmpty()) {
        %>
            <div class="mensagem mensagem-aviso">Não há atendimentos abertos para solicitar exames.</div>
            <div class="acoes">
                <a href="../../atendimentos/cadastrar/index.jsp" class="botao botao-primario">Abrir um atendimento</a>
            </div>
        <%
            } else {
        %>
            <form method="post" action="exames_cad.jsp" class="formulario">

                <div class="grupo grupo-cheio">
                    <label for="atendimento_id">Atendimento <span class="obrigatorio">*</span></label>
                    <select id="atendimento_id" name="atendimento_id" class="campo" required>
                        <option value="">Selecione...</option>
                        <% for (Atendimentos a : abertos) { %>
                            <option value="<%= a.getIdAtendimento() %>">
                                Nº <%= a.getIdAtendimento() %> - <%= a.getNomePaciente() %>
                                (<%= a.getTipoAtendimento() == null ? "—" : a.getTipoAtendimento() %>,
                                <%= fmt.format(a.getDataAtendimento()) %>)
                            </option>
                        <% } %>
                    </select>
                </div>

                <div class="grupo grupo-cheio">
                    <label for="tipo_exame">Tipo de exame <span class="obrigatorio">*</span></label>
                    <select id="tipo_exame" name="tipo_exame" class="campo" required>
                        <option value="">Selecione...</option>
                        <option value="Teste rápido HIV">Teste rápido HIV</option>
                        <option value="Teste rápido sífilis">Teste rápido sífilis</option>
                        <option value="Teste rápido hepatite B">Teste rápido hepatite B</option>
                        <option value="Teste rápido hepatite C">Teste rápido hepatite C</option>
                        <option value="Carga viral HIV">Carga viral HIV</option>
                        <option value="Contagem de CD4">Contagem de CD4</option>
                        <option value="Hemograma completo">Hemograma completo</option>
                    </select>
                </div>

                <div class="grupo">
                    <label for="laboratorio">Laboratório</label>
                    <input type="text" id="laboratorio" name="laboratorio" class="campo" maxlength="100">
                </div>

                <div class="grupo">
                    <label for="profissional_solicitante">Profissional solicitante</label>
                    <input type="text" id="profissional_solicitante" name="profissional_solicitante"
                           class="campo" maxlength="100" value="<%= logado.getNome() %>">
                </div>

                <div class="grupo grupo-cheio">
                    <label for="observacoes">Observações</label>
                    <textarea id="observacoes" name="observacoes" class="campo" rows="3"></textarea>
                </div>

                <p class="formulario-nota"><span class="obrigatorio">*</span> Campo obrigatório</p>

                <div class="acoes">
                    <input type="submit" value="Solicitar exame" class="botao botao-primario">
                    <input type="reset" value="Limpar" class="botao botao-secundario">
                </div>
            </form>
        <%
            }
        %>
            <div class="menu-voltar">
                <a href="../index.html">← Voltar ao menu</a>
            </div>
        </div>
    </body>
</html>