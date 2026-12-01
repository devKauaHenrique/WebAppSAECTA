<%-- 
    Document   : usuarios_cad
    Created on : 30 de nov. de 2026, 16:24:56
    Author     : Kauã Henrique
--%>

<%@page import="model.Pacientes"%>
<%@page import="model.DAO.PacientesDAO"%>
<%@page import="java.util.Date"%>
<%@page import="java.text.SimpleDateFormat"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link href="../../styles/style.css" rel="stylesheet">
        <title>SAE-CTA - Pacientes</title>
    </head>
    <body>
        <h2>Controle de Pacientes (CRTL) - CADASTRAR</h2>
        
        <%
            request.setCharacterEncoding("UTF-8"); 

            // CPF vazio vira NULL
            String cpf = request.getParameter("cpf");
            if (cpf != null && cpf.trim().isEmpty()) {
                cpf = null;
            }
            
            Date dataNascimento = null;
            
            String data = request.getParameter("dataNascimento");
            
            if(data != null && !data.isEmpty()){
                try{
                    dataNascimento = new SimpleDateFormat("yyyy-MM-dd").parse(data);
                }catch(Exception e){
                    System.out.println("Erro na data: " + e);
                }
            }

            // Instância objeto
            Pacientes pac = new Pacientes(
                    0,
                    request.getParameter("nome"),
                    request.getParameter("nomeSocial"),
                    cpf,
                    dataNascimento,
                    request.getParameter("sexo"),
                    request.getParameter("telefone"),
                    request.getParameter("email"),
                    request.getParameter("endereco"),
                    request.getParameter("cidade")
            );

            //SALVAR - GRAVAR
            PacientesDAO pacDAO = new PacientesDAO();

            try {
                if (pacDAO.cadastrar(pac)) {
                    out.println("<br><b>Paciente cadastrado com sucesso!!!</b>");
                } else {
                    out.println("<br><b>Erro ao cadastrar o paciente. Verifique o log do servidor.</b>");
                }
            } catch (IllegalStateException e) {
                out.println("<br><b>Paciente NÃO cadastrado! CPF já existe.</b>");
            }
            
            SimpleDateFormat fmtData     = new SimpleDateFormat("dd/MM/yyyy");
            SimpleDateFormat fmtDataHora = new SimpleDateFormat("dd/MM/yyyy HH:mm:ss");

            // Saída / Processamento (a senha não é exibida)
            out.println("<br><br> <b>Nome.....:</b> " + pac.getNome());
            out.println("<br><br> <b>Nome Social.....:</b> " + pac.getNomeSocial());
            out.println("<br><br> <b>CPF.....:</b> " + pac.getCpf());
            out.println("<br><br> <b>Data de Nascimento.....:</b> "
                + (pac.getDataNascimento() == null ? "" : fmtData.format(pac.getDataNascimento())));
            out.println("<br><br> <b>Sexo.....:</b> " + pac.getSexo());
            out.println("<br><br> <b>Telefone.....:</b> " + pac.getTelefone());
            out.println("<br><br> <b>E-mail.....:</b> " + pac.getEmail());
            out.println("<br><br> <b>Endereço.....:</b> " + pac.getEndereco());
            out.println("<br><br> <b>Cidade.....:</b> " + pac.getCidade());
            out.println("<br><br> <b>Data do Cadastro.....:</b> "
                + (pac.getDataCadastro() == null ? "" : fmtDataHora.format(pac.getDataCadastro())));
        %>
        
        <p> <a href="index.html">Cadastrar outro paciente</a> | <a href="../index.html">Menu de Pacientes</a> </p>
        
    </body>
</html>
