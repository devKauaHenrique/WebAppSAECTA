/*
    Document   : ExamesDAO.java
    Created on : 05 de dez. de 2026, 10:17:41
    Author     : Pedro Paulo 
 */

package model.DAO;

import config.ConectaBanco;
import model.Atendimentos;
import model.Exames;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/*
 * DAO da entidade Exames
 * Métodos: cadastrar, consultarId, registrarResultado, alterarStatus, excluir,
 *          consultaGeral, consultaAtendimentosAbertos
 */

public class ExamesDAO {

    // SELECT base com JOIN: traz também o nome do paciente do atendimento
    private static final String SQL_BASE =
              "SELECT e.*, p.nome AS nome_paciente "
            + "FROM exames e "
            + "INNER JOIN atendimentos a ON a.id_atendimento = e.atendimento_id "
            + "INNER JOIN pacientes p ON p.id_paciente = a.paciente_id ";

    // Preenche um objeto Exames a partir da linha atual do ResultSet
    private Exames montar(ResultSet rs) throws SQLException {
        Exames exame = new Exames();

        exame.setIdExame(rs.getInt("id_exame"));
        exame.setAtendimentoId(rs.getInt("atendimento_id"));
        exame.setTipoExame(rs.getString("tipo_exame"));
        exame.setDataSolicitacao(rs.getDate("data_solicitacao"));
        exame.setDataResultado(rs.getDate("data_resultado"));
        exame.setResultado(rs.getString("resultado"));
        exame.setLaboratorio(rs.getString("laboratorio"));
        exame.setStatus(rs.getString("status"));
        exame.setObservacoes(rs.getString("observacoes"));
        exame.setProfissionalSolicitante(rs.getString("profissional_solicitante"));
        exame.setNomePaciente(rs.getString("nome_paciente"));

        return exame;
    }

    // Fecha a conexão
    private void fechar(Connection conexao) {
        try {
            if (conexao != null) conexao.close();
        } catch (SQLException ex) {
            System.out.println("Erro - SQL: " + ex);
        }
    }

    // + cadastrar(Exames): boolean   (SOLICITAR exame)
    // status = SOLICITADO e data_solicitacao = hoje: o próprio banco preenche
    public boolean cadastrar(Exames p_exame) throws ClassNotFoundException {
        Connection conexao = null;

        try {
            conexao = ConectaBanco.conectar();
            String sql = "INSERT INTO exames (atendimento_id, tipo_exame, laboratorio, "
                       + "observacoes, profissional_solicitante) VALUES (?, ?, ?, ?, ?)";

            PreparedStatement pstm = conexao.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);
            pstm.setInt(1, p_exame.getAtendimentoId());
            pstm.setString(2, p_exame.getTipoExame());
            pstm.setString(3, p_exame.getLaboratorio());
            pstm.setString(4, p_exame.getObservacoes());
            pstm.setString(5, p_exame.getProfissionalSolicitante());
            pstm.executeUpdate(); // Insert, Update, Delete

            // Devolve o id gerado no próprio objeto
            ResultSet rs = pstm.getGeneratedKeys();
            if (rs.next()) {
                p_exame.setIdExame(rs.getInt(1));
            }

            pstm.close();
            return true;
        } catch (SQLException ex) {
            System.out.println("Erro - SQL: " + ex);
            return false;
        } finally {
            fechar(conexao);
        }
    }

    // + consultarId(int p_id): Exames  (retorna objeto com id 0 se não achar)
    public Exames consultarId(int p_id) throws ClassNotFoundException {
        Connection conexao = null;

        try {
            conexao = ConectaBanco.conectar();
            String sql = SQL_BASE + "WHERE e.id_exame = ?";

            PreparedStatement pstm = conexao.prepareStatement(sql);
            pstm.setInt(1, p_id);
            ResultSet rs = pstm.executeQuery(); // SELECT

            Exames exame = new Exames();
            if (rs.next()) {
                exame = montar(rs);
            }

            pstm.close();
            return exame;
        } catch (SQLException ex) {
            System.out.println("Erro - SQL: " + ex);
            return null;
        } finally {
            fechar(conexao);
        }
    }

    // + registrarResultado(Exames): boolean   (REGISTRAR resultado)
    // Grava o resultado e muda o status para CONCLUIDO.
    // Só vale para exame SOLICITADO ou COLETADO (concluído/cancelado não muda mais).
    public boolean registrarResultado(Exames p_exame) throws ClassNotFoundException {
        Connection conexao = null;

        try {
            conexao = ConectaBanco.conectar();
            String sql = "UPDATE exames SET resultado=?, data_resultado=?, laboratorio=?, "
                       + "observacoes=?, "
                       + "status='CONCLUIDO' "
                       + "WHERE id_exame=? AND status IN ('SOLICITADO', 'COLETADO')";

            PreparedStatement pstm = conexao.prepareStatement(sql);
            pstm.setString(1, p_exame.getResultado());

            if (p_exame.getDataResultado() != null) {
                pstm.setDate(2, new java.sql.Date(p_exame.getDataResultado().getTime()));
            } else {
                pstm.setNull(2, Types.DATE);
            }

            pstm.setString(3, p_exame.getLaboratorio());
            pstm.setString(4, p_exame.getObservacoes());
            pstm.setInt(5, p_exame.getIdExame());
            int resp = pstm.executeUpdate(); // Insert, Update, Delete
            pstm.close();

            return resp == 1;
        } catch (SQLException ex) {
            System.out.println("Erro - SQL: " + ex);
            return false;
        } finally {
            fechar(conexao);
        }
    }

    // + alterarStatus(int p_id, String p_status): boolean   (ALTERAR status)
    // CONCLUIDO só se chega por registrarResultado; exame concluído/cancelado não muda mais
    public boolean alterarStatus(int p_id, String p_status) throws ClassNotFoundException {
        if ("CONCLUIDO".equals(p_status)) {
            return false;
        }

        Connection conexao = null;

        try {
            conexao = ConectaBanco.conectar();
            String sql = "UPDATE exames SET status=? "
                       + "WHERE id_exame=? AND status NOT IN ('CONCLUIDO', 'CANCELADO')";

            PreparedStatement pstm = conexao.prepareStatement(sql);
            pstm.setString(1, p_status);
            pstm.setInt(2, p_id);
            int resp = pstm.executeUpdate(); // Insert, Update, Delete
            pstm.close();

            return resp == 1;
        } catch (SQLException ex) {
            System.out.println("Erro - SQL: " + ex);
            return false;
        } finally {
            fechar(conexao);
        }
    }

    // + excluir(int p_id): boolean
    // Só exclui solicitação que ainda está SOLICITADO (sem coleta nem resultado)
    public boolean excluir(int p_id) throws ClassNotFoundException {
        Connection conexao = null;

        try {
            conexao = ConectaBanco.conectar();
            String sql = "DELETE FROM exames WHERE id_exame = ? AND status = 'SOLICITADO'";

            PreparedStatement pstm = conexao.prepareStatement(sql);
            pstm.setInt(1, p_id);
            int resp = pstm.executeUpdate(); // Insert, Update, Delete
            pstm.close();

            return resp == 1;
        } catch (SQLException ex) {
            System.out.println("Erro - SQL: " + ex);
            return false;
        } finally {
            fechar(conexao);
        }
    }

    // + consultaGeral(): List  (CONSULTAR exames - todos)
    public List<Exames> consultaGeral() throws ClassNotFoundException {
        return consultaGeral(null);
    }

    // + consultaGeral(String p_status): List  (CONSULTAR exames - filtrando por status)
    // p_status vazio ou null = todos os exames
    public List<Exames> consultaGeral(String p_status) throws ClassNotFoundException {
        List<Exames> lista = new ArrayList<>();
        Connection conexao = null;

        try {
            conexao = ConectaBanco.conectar();

            boolean filtra = p_status != null && !p_status.trim().isEmpty();
            String sql = SQL_BASE + (filtra ? "WHERE e.status = ? " : "")
                       + "ORDER BY e.data_solicitacao DESC, e.id_exame DESC";

            PreparedStatement pstm = conexao.prepareStatement(sql);
            if (filtra) {
                pstm.setString(1, p_status);
            }
            ResultSet rs = pstm.executeQuery(); // SELECT

            while (rs.next()) {
                lista.add(montar(rs));
            }

            pstm.close();
            return lista;
        } catch (SQLException ex) {
            System.out.println("Erro - SQL: " + ex);
            return null;
        } finally {
            fechar(conexao);
        }
    }

    // + consultaAtendimentosAbertos(): List<Atendimentos>
    // Atendimentos ABERTOS (alimenta o <select> do formulário de solicitar exame)
    public List<Atendimentos> consultaAtendimentosAbertos() throws ClassNotFoundException {
        List<Atendimentos> lista = new ArrayList<>();
        Connection conexao = null;

        try {
            conexao = ConectaBanco.conectar();
            String sql = "SELECT a.id_atendimento, a.data_atendimento, a.tipo_atendimento, "
                       + "p.nome AS nome_paciente "
                       + "FROM atendimentos a "
                       + "INNER JOIN pacientes p ON p.id_paciente = a.paciente_id "
                       + "WHERE a.status = 'ABERTO' "
                       + "ORDER BY a.data_atendimento DESC";

            PreparedStatement pstm = conexao.prepareStatement(sql);
            ResultSet rs = pstm.executeQuery(); // SELECT

            while (rs.next()) {
                Atendimentos atend = new Atendimentos();
                atend.setIdAtendimento(rs.getInt("id_atendimento"));
                atend.setDataAtendimento(rs.getTimestamp("data_atendimento"));
                atend.setTipoAtendimento(rs.getString("tipo_atendimento"));
                atend.setNomePaciente(rs.getString("nome_paciente"));
                lista.add(atend);
            }

            pstm.close();
            return lista;
        } catch (SQLException ex) {
            System.out.println("Erro - SQL: " + ex);
            return null;
        } finally {
            fechar(conexao);
        }
    }
}