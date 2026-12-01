
package model.DAO;

import config.ConectaBanco;
import model.Pacientes;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 * DAO da entidade Pacientes
 * Métodos: cadastrar, consultarId, alterar, excluir, consultaGeral, pesquisarPorNome
 */

public class PacientesDAO {
    
    // Preenche um objeto Pacientes a partir da linha atual do ResultSet
    private Pacientes montar(ResultSet rs) throws SQLException{
        Pacientes pac = new Pacientes();
        
        pac.setIdPaciente(rs.getInt("id_paciente"));
        pac.setNome(rs.getString("nome"));
        pac.setNomeSocial(rs.getString("nome_social"));
        pac.setCpf(rs.getString("cpf"));
        pac.setDataNascimento(rs.getDate("data_nascimento"));
        pac.setSexo(rs.getString("sexo"));
        pac.setTelefone(rs.getString("telefone"));
        pac.setEmail(rs.getString("email"));
        pac.setEndereco(rs.getString("endereco"));
        pac.setCidade(rs.getString("cidade"));
        pac.setDataCadastro(rs.getTimestamp("data_cadastro"));
        
        return pac;
    }
    
    // Fecha a conexão
    private void fechar(Connection conexao) {
        try {
            if (conexao != null) conexao.close();
        } catch (SQLException ex) {
            System.out.println("Erro - SQL: " + ex);
        }
    }
    
    // + cadastrar(Pacientes): boolean (NOVO)
    public boolean cadastrar(Pacientes p_pac) throws ClassNotFoundException{
        Connection conexao = null;
        
        try{
            conexao = ConectaBanco.conectar();
            String sql = "INSERT INTO pacientes (nome, nome_social, cpf, data_nascimento, sexo, telefone, email, endereco, cidade, "
                       + " data_cadastro) "
                       + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
            
            PreparedStatement pstm = conexao.prepareStatement(sql);
            pstm.setString(1, p_pac.getNome());
            pstm.setString(2, p_pac.getNomeSocial());
            pstm.setString(3, p_pac.getCpf());
            pstm.setDate(4, p_pac.getDataNascimento() == null ? null : new java.sql.Date(p_pac.getDataNascimento().getTime()));
            pstm.setString(5, p_pac.getSexo());
            pstm.setString(6, p_pac.getTelefone());
            pstm.setString(7, p_pac.getEmail());
            pstm.setString(8, p_pac.getEndereco());
            pstm.setString(9, p_pac.getCidade());
            
            Timestamp agora = new Timestamp(System.currentTimeMillis());
            pstm.setTimestamp(10, agora);
            p_pac.setDataCadastro(agora);
            
            pstm.executeUpdate(); //Insert, Update, Delete
            pstm.close();
            
            return true;
        }catch(SQLException ex){
            System.out.println("Erro - SQL: " + ex);
            if (ex.getErrorCode() == 1062) {
                throw new IllegalStateException("CPF já cadastrado");
            }
            return false;
        } finally{
            fechar(conexao);
        }
    }
    
    // + consultarId(int p_id): Pacientes (retorna objeto com id 0 se não achar)
    public Pacientes consultarId(int p_id) throws ClassNotFoundException{
        Connection conexao = null;
        
        try{
            conexao = ConectaBanco.conectar();
            String sql = "SELECT * FROM pacientes WHERE id_paciente = ?";
            
            PreparedStatement pstm = conexao.prepareStatement(sql);
            pstm.setInt(1, p_id);
            
            ResultSet rs = pstm.executeQuery(); // Select
            
            Pacientes pac = new Pacientes();
            
            if (rs.next()){
                pac = montar(rs);
            }
            
            pstm.close();
            return pac;
        }catch(SQLException ex){
            System.out.println("Erro - SQL: " + ex);
            
            return null;
        }finally{
            fechar(conexao);
        }
    }
    
    // + alterar(Pacientes): boolean (EDITAR)
    public boolean alterar(Pacientes p_pac) throws ClassNotFoundException{
        Connection conexao = null;
        
        try{
            conexao = ConectaBanco.conectar();
            String sql = "UPDATE pacientes SET nome=?, nome_social=?, cpf=?, data_nascimento=?, sexo=?, telefone=?, email=?, "
                       + "endereco=?, cidade=?"
                       + "WHERE id_paciente=?";
            
            PreparedStatement pstm = conexao.prepareStatement(sql);
            pstm.setString(1, p_pac.getNome());
            pstm.setString(2, p_pac.getNomeSocial());
            pstm.setString(3, p_pac.getCpf());
            pstm.setDate(4, p_pac.getDataNascimento() == null ? null : new java.sql.Date(p_pac.getDataNascimento().getTime()));
            pstm.setString(5, p_pac.getSexo());
            pstm.setString(6, p_pac.getTelefone());
            pstm.setString(7, p_pac.getEmail());
            pstm.setString(8, p_pac.getEndereco());
            pstm.setString(9, p_pac.getCidade());
            pstm.setInt(10, p_pac.getIdPaciente());
            
            int resp = pstm.executeUpdate(); //Insert, Update, Delete
            pstm.close();
            
            return resp == 1;
        }catch(SQLException ex){
            System.out.println("Erro - SQL: " + ex);
            
            return false;
        }finally{
            fechar(conexao);
        }
    }
    
    // + excluir(int p_id): boolean
    public boolean excluir(int p_id) throws ClassNotFoundException{
        Connection conexao = null;
        
        try{
            conexao = ConectaBanco.conectar();
            String sql = "DELETE FROM pacientes WHERE id_paciente = ?";
            
            PreparedStatement pstm = conexao.prepareStatement(sql);
            pstm.setInt(1, p_id);
            
            int resp = pstm.executeUpdate(); //Insert, Update, Delete
            pstm.close();
            
            return resp == 1;
        }catch(SQLException ex){
            System.out.println("Erro - SQL: " + ex);
            
            return false;
        }finally{
            fechar(conexao);
        }
    }
    
    // + consultaGeral(): List (LISTAR)
    public List<Pacientes> consultaGeral() throws ClassNotFoundException{
        List<Pacientes> lista = new ArrayList<>();
        Connection conexao = null;
        
        try{
            conexao = ConectaBanco.conectar();
            String sql = "SELECT * FROM pacientes ORDER BY id_paciente";
            
            PreparedStatement pstm = conexao.prepareStatement(sql);
            ResultSet rs = pstm.executeQuery(); // Select
            
            while (rs.next()){
                lista.add(montar(rs));
            }
            
            pstm.close();
            return lista;
        }catch(SQLException ex){
            System.out.println("Erro - SQL: " + ex);
            
            return null;
        }finally{
            fechar(conexao);
        }
    }
    
    // + ConsultaPorNome(String p_nome): List (PESQUISAR POR NOME)
    public List<Pacientes> consultarPorNome(String p_nome) throws ClassNotFoundException{
        List<Pacientes> lista = new ArrayList<>();
        Connection conexao = null;
        
        try{
            conexao = ConectaBanco.conectar();
            String sql = "SELECT * FROM pacientes WHERE nome LIKE ? ORDER BY nome";
            
            PreparedStatement pstm = conexao.prepareStatement(sql);
            pstm.setString(1, "%" + p_nome + "%");
            ResultSet rs = pstm.executeQuery(); // Select
            
            while (rs.next()){
                lista.add(montar(rs));
            }
            
            pstm.close();
            return lista;
        }catch(SQLException ex){
            System.out.println("Erro - SQL: " + ex);
            
            return null;
        }finally{
            fechar(conexao);
        }
    }
}
