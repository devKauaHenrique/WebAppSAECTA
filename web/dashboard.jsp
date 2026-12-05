<%-- 
    Document   : dashboard.jsp
    Created on : 30 de nov. de 2026, 15:20:05
    Author     : Kauã Henrique

    Tela inicial do sistema (depois do login). Mostra uma saudação com o
    primeiro nome do usuário logado e cards que levam para cada módulo.
--%>

<%-- Import da classe usada --%>
<%@page import="model.Usuarios"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    // Exibe o primeiro nome do usuário logado (vem da sessão criada no login)
    Usuarios logado = (Usuarios) session.getAttribute("usuarioLogado");

    // Começa vazio: se não houver usuário na sessão, a saudação fica sem nome
    String primeiroNome = "";
    if (logado != null && logado.getNome() != null) {
        // trim() tira espaços das pontas; split(" ")[0] pega só a primeira palavra do nome
        primeiroNome = logado.getNome().trim().split(" ")[0];
    }
%>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link href="styles/style.css" rel="stylesheet">
        <title>SAE-CTA - Dashboard</title>
    </head>
    <body>
        <div class="dashboard">
            <header class="topo">
                <div>
                    <span class="marca">SAE-CTA</span>
                    <%-- Mostra o primeiro nome calculado no scriptlet lá em cima --%>
                    <p class="saudacao">Olá, <b><%= primeiroNome %></b>! O que você quer fazer hoje?</p>
                </div>
                <%-- logout.jsp encerra a sessão e volta para o login --%>
                <a href="logout.jsp" class="botao-sair">Sair</a>
            </header>
            <ul class="cards">
                <%-- Módulo de pacientes --%>
                <li>
                    <a href="pacientes/index.html">
                        <span class="card-icone">🧑‍⚕️</span>
                        <span class="card-titulo">Pacientes</span>
                        <span class="card-desc">Cadastro e lista de pacientes</span>
                    </a>
                </li>
                <%-- Módulo de atendimentos --%>
                <li>
                    <a href="atendimentos/index.html">
                        <span class="card-icone">📋</span>
                        <span class="card-titulo">Atendimentos</span>
                        <span class="card-desc">Registro e acompanhamento</span>
                    </a>
                </li>
                <%-- Módulo de consultas --%>
                <li>
                    <a href="consultas/index.html">
                        <span class="card-icone">🩺</span>
                        <span class="card-titulo">Consultas</span>
                        <span class="card-desc">Sintomas, diagnóstico e retorno</span>
                    </a>
                </li>
                <%-- Módulo de exames --%>
                <li>
                    <a href="exames/index.html">
                        <span class="card-icone">🧪</span>
                        <span class="card-titulo">Exames</span>
                        <span class="card-desc">Solicitações e resultados</span>
                    </a>
                </li>
                <%-- Módulo de usuários (quem pode acessar o sistema) --%>
                <li>
                    <a href="usuarios/index.html">
                        <span class="card-icone">👥</span>
                        <span class="card-titulo">Usuários</span>
                        <span class="card-desc">Quem acessa o sistema</span>
                    </a>
                </li>
            </ul>

        </div>
    </body>
</html>