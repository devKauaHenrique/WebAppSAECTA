/**
    Document   : Usuarios.java
    Created on : 30 de nov. de 2026, 16:23:29
    Author     : Kauã Henrique
 */

package model.DAO;

import config.ConectaBanco;
import model.Usuarios;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/*
 * DAO da entidade Usuarios
 * Métodos: cadastrar, consultarId, autenticar, alterar, excluir, consultaGeral
 */

public class UsuariosDAO {
    
    // Preenche um objeto Usuarios a partir da linha atual do ResultSet
    private Usuarios montar(ResultSet rs) throws SQLException {
        Usuarios user = new Usuarios();
        
        user.setIdUsuario(rs.getInt("id_usuario"));
        user.setNome(rs.getString("nome"));
        user.setCpf(rs.getString("cpf"));
        user.setEmail(rs.getString("email"));
        user.setTelefone(rs.getString("telefone"));
        user.setLogin(rs.getString("login"));
        user.setCargo(rs.getString("cargo"));
        user.setStatus(rs.getString("status"));
        user.setDataCadastro(rs.getTimestamp("data_cadastro"));
        
        return user;
    }
    
    //Fecha a conexão
    private void fechar(Connection conexao) {
        try {
            if (conexao != null) conexao.close();
        } catch (SQLException ex) {
            System.out.println("Erro - SQL: " + ex);
        }
    }
    
    // + cadastrar(Usuarios): boolean
    public boolean cadastrar(Usuarios p_user) throws ClassNotFoundException {
        Connection conexao = null;

        try {
            conexao = ConectaBanco.conectar(); // abrir a conexão
            String sql = "INSERT INTO usuarios (nome, cpf, email, telefone, login, senha, cargo, status) "
                       + "VALUES (?, ?, ?, ?, ?, SHA2(?, 256), ?, ?)"; // senha criptografada

            PreparedStatement pstm = conexao.prepareStatement(sql);
            pstm.setString(1, p_user.getNome());
            pstm.setString(2, p_user.getCpf());
            pstm.setString(3, p_user.getEmail());
            pstm.setString(4, p_user.getTelefone());
            pstm.setString(5, p_user.getLogin());
            pstm.setString(6, p_user.getSenha());
            pstm.setString(7, p_user.getCargo());
            pstm.setString(8, p_user.getStatus());
            pstm.executeUpdate(); // Insert, Update, Delete
            pstm.close();

            return true;
        } catch (SQLException ex) {
            System.out.println("Erro - SQL: " + ex); // ex = CPF ou login já cadastrado
            return false;
        } finally {
            fechar(conexao);
        }
    }
    
    // + consultarId(int p_id): Usuarios  (retorna objeto com id 0 se não achar)
    public Usuarios consultarId(int p_id) throws ClassNotFoundException {
        Connection conexao = null;

        try {
            conexao = ConectaBanco.conectar();
            String sql = "SELECT * FROM usuarios WHERE id_usuario = ?";

            PreparedStatement pstm = conexao.prepareStatement(sql);
            pstm.setInt(1, p_id);
            ResultSet rs = pstm.executeQuery(); // Select

            Usuarios user = new Usuarios();
            if (rs.next()) {
                user = montar(rs);
            }

            pstm.close();
            return user;
        } catch (SQLException ex) {
            System.out.println("Erro - SQL: " + ex);
            return null;
        } finally {
            fechar(conexao);
        }
    }
    
    // + autenticar(String login, String senha): Usuarios (Responsável pelo LOGIN)
    // Retorna o usuário se login/senha estiverem corretos e o status for ATIVO; senão, null
    public Usuarios autenticar(String p_login, String p_senha) throws ClassNotFoundException {
        Connection conexao = null;

        try {
            conexao = ConectaBanco.conectar();
            String sql = "SELECT * FROM usuarios WHERE login = ? AND senha = SHA2(?, 256) AND status = 'ATIVO'";

            PreparedStatement pstm = conexao.prepareStatement(sql);
            pstm.setString(1, p_login);
            pstm.setString(2, p_senha);
            ResultSet rs = pstm.executeQuery();

            Usuarios user = null;
            if (rs.next()) {
                user = montar(rs);
            }

            pstm.close();
            return user;
        } catch (SQLException ex) {
            System.out.println("Erro - SQL: " + ex);
            return null;
        } finally {
            fechar(conexao);
        }
    }
    
    // + alterar(Usuarios): boolean
    // Se a senha vier vazia, mantém a senha atual do banco
    public boolean alterar(Usuarios p_user) throws ClassNotFoundException {
        Connection conexao = null;

        try {
            conexao = ConectaBanco.conectar();
            boolean trocaSenha = p_user.getSenha() != null && !p_user.getSenha().isEmpty();

            String sql;
            if (trocaSenha) {
                sql = "UPDATE usuarios SET nome=?, cpf=?, email=?, telefone=?, login=?, cargo=?, status=?, senha=SHA2(?, 256) "
                    + "WHERE id_usuario=?";
            } else {
                sql = "UPDATE usuarios SET nome=?, cpf=?, email=?, telefone=?, login=?, cargo=?, status=? "
                    + "WHERE id_usuario=?"; // Se a senha vier vazia, mantém a senha atual do banco
            }

            PreparedStatement pstm = conexao.prepareStatement(sql);
            pstm.setString(1, p_user.getNome());
            pstm.setString(2, p_user.getCpf());
            pstm.setString(3, p_user.getEmail());
            pstm.setString(4, p_user.getTelefone());
            pstm.setString(5, p_user.getLogin());
            pstm.setString(6, p_user.getCargo());
            pstm.setString(7, p_user.getStatus());
            if (trocaSenha) {
                pstm.setString(8, p_user.getSenha());
                pstm.setInt(9, p_user.getIdUsuario());
            } else {
                pstm.setInt(8, p_user.getIdUsuario());
            }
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
    // Falha/False se o usuário já tiver atendimentos (chave estrangeira)
    public boolean excluir(int p_id) throws ClassNotFoundException {
        Connection conexao = null;

        try {
            conexao = ConectaBanco.conectar();
            String sql = "DELETE FROM usuarios WHERE id_usuario = ?";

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
    
    // + consultaGeral(): List  (Listagem)
    public List<Usuarios> consultaGeral() throws ClassNotFoundException {
        List<Usuarios> lista = new ArrayList<>();
        Connection conexao = null;

        try {
            conexao = ConectaBanco.conectar();
            String sql = "SELECT * FROM usuarios ORDER BY id_usuario";

            PreparedStatement pstm = conexao.prepareStatement(sql);
            ResultSet rs = pstm.executeQuery(); // Select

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
