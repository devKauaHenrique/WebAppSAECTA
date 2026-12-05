/**
    Document   : Usuarios.java
    Created on : 30 de nov. de 2026, 16:23:29
    Author     : Kauã Henrique
 */

package model;

// Import da classe usada para guardar a data de cadastro
import java.util.Date;

/*
 * Model da entidade Usuarios (quem acessa o sistema: Diretores, Administrativos, Enfermeiros e Médicos).
 * Representa a tabela: usuarios
 */

public class Usuarios {
    // Atributos
    private int idUsuario;         // Chave primaria (gerada pelo banco no cadastro)
    private String nome;           // Nome completo (obrigatorio)
    private String cpf;            // CPF (opcional, null quando nao informado)
    private String email;          // E-mail (opcional)
    private String telefone;       // Telefone (opcional)
    private String login;          // Login usado para entrar no sistema (obrigatorio, nao repete)
    private String senha;          // Senha de acesso (obrigatoria no cadastro)
    private String cargo;          // DIRETOR, ADMINISTRATIVO, ENFERMEIRO ou MEDICO
    private String status;         // ATIVO ou INATIVO (so usuario ATIVO consegue logar)
    private Date dataCadastro;     // Data/hora do cadastro (preenchida pelo banco, nao vem do formulario)
    
    // Métodos Construtores
    public Usuarios() {
    }
    
    // Construtor completo: cria o objeto ja com os dados do usuario.
    public Usuarios(int p_id, String p_nome, String p_cpf, String p_email, String p_telefone,
                    String p_login, String p_senha, String p_cargo, String p_status) {
        
        // this.atributo = parametro: guarda o valor recebido dentro do objeto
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
    
    // So tem setter (e nao esta no construtor completo): o DAO preenche
    // este campo ao ler o usuario do banco.
    public void setDataCadastro(Date p_data) { 
        this.dataCadastro = p_data; 
    }
    
    // Métodos Getters
    // Getters: devolvem o valor de um atributo. Sao usados nos JSPs,
    // por exemplo user.getNome() para mostrar o nome na tela.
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