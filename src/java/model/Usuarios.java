/**
    Document   : Usuarios.java
    Created on : 30 de nov. de 2026, 16:23:29
    Author     : Kauã Henrique
 */

package model;
import java.util.Date;

/*
 * Model da entidade Usuarios (quem acessa o sistema: Diretores, Administrativos, Enfermeiros e Médicos).
 * Representa a tabela: usuarios
 */

public class Usuarios {
    // Atributos
    private int idUsuario;
    private String nome;
    private String cpf;
    private String email;
    private String telefone;
    private String login;
    private String senha;
    private String cargo;
    private String status;
    private Date dataCadastro;
    
    // Métodos Construtores
    public Usuarios() {
    }
    
    public Usuarios(int p_id, String p_nome, String p_cpf, String p_email, String p_telefone,
                    String p_login, String p_senha, String p_cargo, String p_status) {
        
        this.idUsuario = p_id;
        this.nome = p_nome;
        this.cpf = p_cpf;
        this.email = p_email;
        this.telefone = p_telefone;
        this.login = p_login;
        this.senha = p_senha;
        this.cargo = p_cargo;
        this.status = p_status;
    }
    
    // Métodos Setters
    public void setIdUsuario(int p_id) { 
        this.idUsuario = p_id; 
    }
    
    public void setNome(String p_nome) {
        this.nome = p_nome; 
    }
    
    public void setCpf(String p_cpf) { 
        this.cpf = p_cpf; 
    }
    
    public void setEmail(String p_email) { 
        this.email = p_email; 
    }
    
    public void setTelefone(String p_telefone) { 
        this.telefone = p_telefone; 
    }
    
    public void setLogin(String p_login) { 
        this.login = p_login; 
    }
    
    public void setSenha(String p_senha) { 
        this.senha = p_senha; 
    }
    
    public void setCargo(String p_cargo) { 
        this.cargo = p_cargo; 
    }
    
    public void setStatus(String p_status) { 
        this.status = p_status; 
    }
    
    public void setDataCadastro(Date p_data) { 
        this.dataCadastro = p_data; 
    }
    
    // Métodos Getters
    public int getIdUsuario() { 
        return this.idUsuario; 
    }
    
    public String getNome() { 
        return this.nome; 
    }
    
    public String getCpf() { 
        return this.cpf; 
    }
    
    public String getEmail() { 
        return this.email; 
    }
    
    public String getTelefone() { 
        return this.telefone; 
    }
    
    public String getLogin() { 
        return this.login; 
    }
    
    public String getSenha() { 
        return this.senha; 
    }
    
    public String getCargo() { 
        return this.cargo; 
    }
    
    public String getStatus() { 
        return this.status; 
    }
    
    public Date getDataCadastro() { 
        return this.dataCadastro; 
    }
}
