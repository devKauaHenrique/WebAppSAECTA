/**
    Document   : Pacientes.java
    Created on : 01 de dez. de 2026, 15:42:29
    Author     : Kauê Lauredo
 */

package model;

// Import da classe usada para guardar datas (nascimento e cadastro)
import java.util.Date;

/*
 * Model da entidade Pacientes (pessoas atendidas pelo sistema).
 * Representa a tabela: pacientes
 */

public class Pacientes {
    // Atributos
    private int idPaciente;        // Chave primaria (gerada pelo banco no cadastro)
    private String nome;           // Nome completo (obrigatorio)
    private String nomeSocial;     // Nome social (opcional)
    private String cpf;            // CPF (opcional, null quando nao informado)
    private Date dataNascimento;   // Data de nascimento (opcional)
    private String sexo;           // MASCULINO, FEMININO ou OUTRO
    private String telefone;       // Telefone (opcional)
    private String email;          // E-mail (opcional)
    private String endereco;       // Endereco (opcional)
    private String cidade;         // Cidade (opcional)
    private Date dataCadastro;     // Data/hora do cadastro (preenchida pelo banco, nao vem do formulario)
    
    // Métodos Construtores
    public Pacientes(){
        
    }
    
    // Construtor completo: cria o objeto ja com os dados do paciente.
    public Pacientes(int p_id, String p_nome, String p_nomeSocial, String p_cpf, Date p_dataNascimento, String p_sexo, 
                    String p_telefone, String p_email, String p_endereco, String p_cidade){
        this.idPaciente = p_id;
        this.nome = p_nome;
        this.nomeSocial = p_nomeSocial;
        this.cpf = p_cpf;
        this.dataNascimento = p_dataNascimento;
        this.sexo = p_sexo;
        this.telefone = p_telefone;
        this.email = p_email;
        this.endereco = p_endereco;
        this.cidade = p_cidade;
    }
    
    // Métodos Setters 
    public void setIdPaciente(int p_id){
        this.idPaciente = p_id;
    }
    
    public void setNome(String p_nome){
        this.nome = p_nome;
    }
    
    public void setNomeSocial(String p_nomeSocial){
        this.nomeSocial = p_nomeSocial;
    }
    
    public void setCpf(String p_cpf){
        this.cpf = p_cpf;
    }
    
    public void setDataNascimento(Date p_data){
        this.dataNascimento = p_data;
    }
    
    public void setSexo(String p_sexo){
        this.sexo = p_sexo;
    }
    
    public void setTelefone(String p_telefone){
        this.telefone = p_telefone;
    }
    
    public void setEmail(String p_email){
        this.email = p_email;
    }
    
    public void setEndereco(String p_endereco){
        this.endereco = p_endereco;
    }
    
    public void setCidade(String p_cidade){
        this.cidade = p_cidade;
    }
    
    public void setDataCadastro(Date p_data){
        this.dataCadastro = p_data;
    }
    
    // Métodos Getters
    public int getIdPaciente() {
        return this.idPaciente;
    }

    public String getNome() {
        return this.nome;
    }
    
    public String getNomeSocial() {
        return this.nomeSocial;
    }

    public String getCpf() {
        return this.cpf;
    }

    public Date getDataNascimento() {
        return this.dataNascimento;
    }
    
    public String getSexo() {
        return this.sexo;
    }

    public String getTelefone() {
        return this.telefone;
    }

    public String getEmail() {
        return this.email;
    }

    public String getEndereco() {
        return this.endereco;
    }
    
    public String getCidade() {
        return this.cidade;
    }
    
    public Date getDataCadastro() {
        return this.dataCadastro;
    }
}