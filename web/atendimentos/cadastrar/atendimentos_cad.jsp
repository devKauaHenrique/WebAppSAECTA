<%-- 
    Document   : atendimentos_cad
    Author     : Kauã Henrique
    CRTL - Abrir atendimento
--%>

<%@page import="model.Usuarios"%>
<%@page import="model.Atendimentos"%>
<%@page import="model.DAO.AtendimentosDAO"%>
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
            <h2>Controle de Atendimentos (CRTL) - ABRIR</h2>
        <%
            request.setCharacterEncoding("UTF-8"); //Encoding "UTF-8"

            Usuarios logado = (Usuarios) session.getAttribute("usuarioLogado");

            if (logado == null) {
                out.println("<br> <b>Faça login antes de abrir um atendimento.</b> ");
            } else {
                // Instância obj. / Entrada (id 0: o banco gera sozinho; usuário = quem está logado)
                Atendimentos atend = new Atendimentos(
                        0,
                        Integer.parseInt(request.getParameter("paciente_id")),
                        logado.getIdUsuario(),
                        request.getParameter("tipo_atendimento"),
                        request.getParameter("motivo"),
                        "ABERTO",
                        request.getParameter("observacao"),
                        request.getParameter("prioridade"));

                //SALVAR - GRAVAR
                AtendimentosDAO atendDAO = new AtendimentosDAO();

                if (atendDAO.cadastrar(atend) == true) {
                    out.println("<br> <b>Atendimento aberto com sucesso!!!</b> ");
                } else {
                    out.println("<br> <b>Atendimento NÃO aberto!</b> ");
                }

                // Saída / Processamento
                out.println("<br><br> <b>Tipo......:</b> " + atend.getTipoAtendimento());
                out.println("<br> <b>Prioridade:</b> " + atend.getPrioridade());
                out.println("<br> <b>Atendente.:</b> " + logado.getNome());
            }
        %>
            <div class="acoes">
                <a href="index.jsp" class="botao botao-primario">Abrir outro</a>
                <a href="../index.html" class="botao botao-secundario">Menu de Atendimentos</a>
            </div>
        </div>
    </body>
</html>