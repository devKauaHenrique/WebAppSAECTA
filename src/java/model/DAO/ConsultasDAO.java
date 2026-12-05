
package model.DAO;

import config.ConectaBanco;
import model.Atendimentos;
import model.Consultas;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/*  
 * DAO da entidade Consultas
 * Métodos: cadastrar, consultarId, alterar, consultaGeral, consultaAtendimentosDisponiveis
 */

public class ConsultasDAO {
    
    // SELECT base com JOIN: traz o paciente e os dados do atendimento da consulta
    private static final String SQL_BASE =
              "SELECT c.*, p.nome AS nome_paciente, a.tipo_atendimento, a.status AS status_atendimento "
            + "FROM consultas c "
            + "INNER JOIN atendimentos a ON a.id_atendimento = c.atendimento_id "
            + "INNER JOIN pacientes p ON p.id_paciente = a.paciente_id ";

    // Preenche um objeto Consultas a partir da linha atual do ResultSet
    private Consultas montar(ResultSet rs) throws SQLException {
        Consultas cons = new Consultas();

        cons.setIdConsulta(rs.getInt("id_consulta"));
        cons.setAtendimentoId(rs.getInt("atendimento_id"));
        cons.setSintomas(rs.getString("sintomas"));
        cons.setDiagnostico(rs.getString("diagnostico"));
        cons.setEncaminhamento(rs.getString("encaminhamento"));
        cons.setMedicamentos(rs.getString("medicamentos"));
        cons.setObservacoes(rs.getString("observacoes"));
        cons.setRetorno(rs.getDate("retorno"));
        cons.setProfissional(rs.getString("profissional"));
        cons.setDataConsulta(rs.getTimestamp("data_consulta"));
        cons.setNomePaciente(rs.getString("nome_paciente"));
        cons.setTipoAtendimento(rs.getString("tipo_atendimento"));
        cons.setStatusAtendimento(rs.getString("status_atendimento"));

        return cons;
    }
    
    // Fecha a conexão
    private void fechar(Connection conexao) {
        try {
            if (conexao != null) conexao.close();
        } catch (SQLException ex) {
            System.out.println("Erro - SQL: " + ex);
        }
    }
    
    // + cadastrar(Consultas): boolean   (REGISTRAR consulta)
    // Falha se o atendimento já tiver consulta (atendimento_id é UNIQUE)
    public boolean cadastrar(Consultas p_cons) throws ClassNotFoundException {
        Connection conexao = null;

        try {
            conexao = ConectaBanco.conectar();
            String sql = "INSERT INTO consultas (atendimento_id, sintomas, diagnostico, encaminhamento, "
                       + "medicamentos, observacoes, retorno, profissional) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";

            PreparedStatement pstm = conexao.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);
            pstm.setInt(1, p_cons.getAtendimentoId());
            pstm.setString(2, p_cons.getSintomas());
            pstm.setString(3, p_cons.getDiagnostico());
            pstm.setString(4, p_cons.getEncaminhamento());
            pstm.setString(5, p_cons.getMedicamentos());
            pstm.setString(6, p_cons.getObservacoes());

            // Retorno é opcional: sem data, grava NULL
            if (p_cons.getRetorno() != null) {
                pstm.setDate(7, new java.sql.Date(p_cons.getRetorno().getTime()));
            } else {
                pstm.setNull(7, Types.DATE);
            }

            pstm.setString(8, p_cons.getProfissional());
            pstm.executeUpdate(); // Insert, Update, Delete

            // Devolve o id gerado no próprio objeto
            ResultSet rs = pstm.getGeneratedKeys();
            if (rs.next()) {
                p_cons.setIdConsulta(rs.getInt(1));
            }

            pstm.close();
            return true;
        } catch (SQLException ex) {
            System.out.println("Erro - SQL: " + ex); // ex.: atendimento já tem consulta
            return false;
        } finally {
            fechar(conexao);
        }
    }
    
    // + consultarId(int p_id): Consultas  (retorna objeto com id 0 se não achar)
    public Consultas consultarId(int p_id) throws ClassNotFoundException {
        Connection conexao = null;

        try {
            conexao = ConectaBanco.conectar();
            String sql = SQL_BASE + "WHERE c.id_consulta = ?";

            PreparedStatement pstm = conexao.prepareStatement(sql);
            pstm.setInt(1, p_id);
            ResultSet rs = pstm.executeQuery(); // SELECT

            Consultas cons = new Consultas();
            if (rs.next()) {
                cons = montar(rs);
            }

            pstm.close();
            return cons;
        } catch (SQLException ex) {
            System.out.println("Erro - SQL: " + ex);
            return null;
        } finally {
            fechar(conexao);
        }
    }
    
    // + alterar(Consultas): boolean   (ATUALIZAR informações)
    // Só altera se o atendimento da consulta ainda NÃO foi encerrado
    public boolean alterar(Consultas p_cons) throws ClassNotFoundException {
        Connection conexao = null;

        try {
            conexao = ConectaBanco.conectar();
            String sql = "UPDATE consultas c "
                       + "INNER JOIN atendimentos a ON a.id_atendimento = c.atendimento_id "
                       + "SET c.sintomas=?, c.diagnostico=?, c.encaminhamento=?, c.medicamentos=?, "
                       + "c.observacoes=?, c.retorno=?, c.profissional=? "
                       + "WHERE c.id_consulta=? AND a.status <> 'ENCERRADO'";

            PreparedStatement pstm = conexao.prepareStatement(sql);
            pstm.setString(1, p_cons.getSintomas());
            pstm.setString(2, p_cons.getDiagnostico());
            pstm.setString(3, p_cons.getEncaminhamento());
            pstm.setString(4, p_cons.getMedicamentos());
            pstm.setString(5, p_cons.getObservacoes());

            if (p_cons.getRetorno() != null) {
                pstm.setDate(6, new java.sql.Date(p_cons.getRetorno().getTime()));
            } else {
                pstm.setNull(6, Types.DATE);
            }

            pstm.setString(7, p_cons.getProfissional());
            pstm.setInt(8, p_cons.getIdConsulta());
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
    
    // + consultaGeral(): List  (HISTÓRICO - mais recentes primeiro)
    public List<Consultas> consultaGeral() throws ClassNotFoundException {
        List<Consultas> lista = new ArrayList<>();
        Connection conexao = null;

        try {
            conexao = ConectaBanco.conectar();
            String sql = SQL_BASE + "ORDER BY c.data_consulta DESC";

            PreparedStatement pstm = conexao.prepareStatement(sql);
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
    
    // + consultaAtendimentosDisponiveis(): List<Atendimentos>
    // Atendimentos ABERTOS que ainda NÃO têm consulta (alimenta o <select> do formulário)
    public List<Atendimentos> consultaAtendimentosDisponiveis() throws ClassNotFoundException {
        List<Atendimentos> lista = new ArrayList<>();
        Connection conexao = null;

        try {
            conexao = ConectaBanco.conectar();
            String sql = "SELECT a.id_atendimento, a.data_atendimento, a.tipo_atendimento, p.nome AS nome_paciente "
                       + "FROM atendimentos a "
                       + "INNER JOIN pacientes p ON p.id_paciente = a.paciente_id "
                       + "LEFT JOIN consultas c ON c.atendimento_id = a.id_atendimento "
                       + "WHERE a.status = 'ABERTO' AND c.id_consulta IS NULL "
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
