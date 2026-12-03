/*
    Document   : Pacientes.java
    Created on : 02 de dez. de 2026, 20:54:52
    Author     : Raquel Telles
 */

package model.DAO;

import config.ConectaBanco;
import model.Atendimentos;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/*
 * DAO da entidade Atendimentos
 * Métodos: cadastrar, consultarId, alterar, encerrar, consultaGeral
 */

public class AtendimentosDAO {
    
    // SELECT com JOIN: traz também o nome do paciente e do usuário
    private static final String SQL_BASE =
              "SELECT a.*, p.nome AS nome_paciente, u.nome AS nome_usuario "
            + "FROM atendimentos a "
            + "INNER JOIN pacientes p ON p.id_paciente = a.paciente_id "
            + "INNER JOIN usuarios u ON u.id_usuario = a.usuario_id ";
    
    // Preenche um objeto Atendimentos a partir da linha atual do ResultSet
    private Atendimentos montar(ResultSet rs) throws SQLException {
        Atendimentos atend = new Atendimentos();
        
        atend.setIdAtendimento(rs.getInt("id_atendimento"));
        atend.setPacienteId(rs.getInt("paciente_id"));
        atend.setUsuarioId(rs.getInt("usuario_id"));
        atend.setDataAtendimento(rs.getTimestamp("data_atendimento"));
        atend.setTipoAtendimento(rs.getString("tipo_atendimento"));
        atend.setMotivo(rs.getString("motivo"));
        atend.setStatus(rs.getString("status"));
        atend.setObservacao(rs.getString("observacao"));
        atend.setPrioridade(rs.getString("prioridade"));
        atend.setDataEncerramento(rs.getTimestamp("data_encerramento"));
        atend.setNomePaciente(rs.getString("nome_paciente"));
        atend.setNomeUsuario(rs.getString("nome_usuario"));

        return atend;
    }
    
    // Fecha a conexão
    private void fechar(Connection conexao) {
        try {
            if (conexao != null) conexao.close();
        } catch (SQLException ex) {
            System.out.println("Erro - SQL: " + ex);
        }
    }
    
    // + cadastrar(Atendimentos): boolean   (ABRIR atendimento)
    // status = ABERTO e data_atendimento = agora: o próprio banco preenche
    public boolean cadastrar(Atendimentos p_atend) throws ClassNotFoundException {
        Connection conexao = null;

        try {
            conexao = ConectaBanco.conectar();
            String sql = "INSERT INTO atendimentos (paciente_id, usuario_id, tipo_atendimento, motivo, observacao, prioridade) "
                       + "VALUES (?, ?, ?, ?, ?, ?)";

            PreparedStatement pstm = conexao.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);
            pstm.setInt(1, p_atend.getPacienteId());
            pstm.setInt(2, p_atend.getUsuarioId());
            pstm.setString(3, p_atend.getTipoAtendimento());
            pstm.setString(4, p_atend.getMotivo());
            pstm.setString(5, p_atend.getObservacao());
            pstm.setString(6, p_atend.getPrioridade());
            pstm.executeUpdate(); // Insert, Update, Delete
            
            ResultSet rs = pstm.getGeneratedKeys();

            if (rs.next()) {
                p_atend.setIdAtendimento(rs.getInt(1));
            }
            
            pstm.close();

            return true;
        } catch (SQLException ex) {
            System.out.println("Erro - SQL: " + ex); // ex.: paciente ou usuário inexistente
            return false;
        } finally {
            fechar(conexao);
        }
    }
    
    // + consultarId(int p_id): Atendimentos  (retorna objeto com id 0 se não achar)
    public Atendimentos consultarId(int p_id) throws ClassNotFoundException {
        Connection conexao = null;

        try {
            conexao = ConectaBanco.conectar();
            String sql = SQL_BASE + "WHERE a.id_atendimento = ?";

            PreparedStatement pstm = conexao.prepareStatement(sql);
            pstm.setInt(1, p_id);
            ResultSet rs = pstm.executeQuery(); // SELECT

            Atendimentos atend = new Atendimentos();
            if (rs.next()) {
                atend = montar(rs);
            }

            pstm.close();
            return atend;
        } catch (SQLException ex) {
            System.out.println("Erro - SQL: " + ex);
            return null;
        } finally {
            fechar(conexao);
        }
    }
    
    // + alterar(Atendimentos): boolean   (EDITAR)
    // Só altera atendimento que ainda NÃO foi encerrado
    public boolean alterar(Atendimentos p_atend) throws ClassNotFoundException {
        Connection conexao = null;

        try {
            conexao = ConectaBanco.conectar();
            String sql = "UPDATE atendimentos SET tipo_atendimento=?, motivo=?, observacao=?, prioridade=? "
                       + "WHERE id_atendimento=? AND status <> 'ENCERRADO'";

            PreparedStatement pstm = conexao.prepareStatement(sql);
            pstm.setString(1, p_atend.getTipoAtendimento());
            pstm.setString(2, p_atend.getMotivo());
            pstm.setString(3, p_atend.getObservacao());
            pstm.setString(4, p_atend.getPrioridade());
            pstm.setInt(5, p_atend.getIdAtendimento());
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
    
    // + encerrar(int p_id): boolean   (ENCERRAR atendimento)
    // Muda o status e grava a data/hora do encerramento; falha se já estiver encerrado
    public boolean encerrar(int p_id) throws ClassNotFoundException {
        Connection conexao = null;

        try {
            conexao = ConectaBanco.conectar();
            String sql = "UPDATE atendimentos SET status='ENCERRADO', data_encerramento=NOW() "
                       + "WHERE id_atendimento=? AND status <> 'ENCERRADO'";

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
    
    // + consultaGeral(): List  (LISTAR - mais recentes primeiro)
    public List<Atendimentos> consultaGeral() throws ClassNotFoundException {
        List<Atendimentos> lista = new ArrayList<>();
        Connection conexao = null;

        try {
            conexao = ConectaBanco.conectar();
            String sql = SQL_BASE + "ORDER BY a.data_atendimento DESC";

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
}
