/**
    Document   : Atendimentos.java
    Created on : 03 de dez. de 2026, 20:42:20
    Author     : Raquel Telles
 */
package model;

import java.util.Date;

/*
 * Model da entidade Atendimentos (atendimento realizado ao paciente).
 * Representa a tabela: atendimentos
 */

public class Atendimentos {
   
    // Atributos
    private int idAtendimento;
    private int pacienteId;
    private int usuarioId;
    private Date dataAtendimento;
    private String tipoAtendimento;
    private String motivo;
    private String status;
    private String observacao;
    private String prioridade;
    private Date dataEncerramento;
    
    // Atributos só para exibição
    private String nomePaciente;
    private String nomeUsuario;
    
    // Métodos Construtores
    public Atendimentos(){
    }
    
    public Atendimentos(int p_id, int p_pacienteId, int p_usuarioId, String p_tipo, String p_motivo, 
                        String p_status, String p_observacao, String p_prioridade){
        
        this.idAtendimento = p_id;
        this.pacienteId = p_pacienteId;
        this.usuarioId = p_usuarioId;
        this.tipoAtendimento = p_tipo;
        this.motivo = p_motivo;
        this.status = p_status;
        this.observacao = p_observacao;
        this.prioridade = p_prioridade;
    }
    
    // Métodos Setters 
    public void setIdAtendimento(int p_id){
        this.idAtendimento = p_id;
    }
    
    public void setPacienteId(int p_id){
        this.pacienteId = p_id;
    }
    
    public void setUsuarioId(int p_id){
        this.usuarioId = p_id;
    }
    
    public void setDataAtendimento(Date p_data){
        this.dataAtendimento = p_data;
    }
    
    public void setTipoAtendimento (String p_tipo){
        this.tipoAtendimento = p_tipo;
    }
    
    public void setMotivo(String p_motivo){
    this.motivo = p_motivo;
    }
    
    public void setStatus(String p_status){
        this.status = p_status;
    }
    
    public void setObservacao(String p_obs){
        this.observacao = p_obs;
    }
    
    public void setPrioridade(String p_prioridade){
        this.prioridade = p_prioridade;
    }
    
    public void setDataEncerramento(Date p_data){
        this.dataEncerramento = p_data;
    }
    
    public void setNomePaciente(String p_nome){
        this.nomePaciente = p_nome;
    }
    
    public void setNomeUsuario(String p_nome){
        this.nomeUsuario = p_nome;
    }  
    
    // Métodos Getters
    public int getIdAtendimento() {
        return this.idAtendimento;
    }

    public int getPacienteId() {
        return this.pacienteId;
    }
    
    public int getUsuarioId() {
        return this.usuarioId;
    }

    public Date getDataAtendimento() {
        return this.dataAtendimento;
    }

    public String getTipoAtendimento() {
        return this.tipoAtendimento;
    }
    
    public String getMotivo() {
        return this.motivo;
    }
    
    public String getStatus() {
        return this.status;
    }

    public String getObservacao() {
        return this.observacao;
    }

    public String getPrioridade() {
        return this.prioridade;
    }
    
    public Date getDataEncerramento() {
        return this.dataEncerramento;
    }
    
    public String getNomePaciente() {
        return this.nomePaciente;
    }
    
    public String getNomeUsuario() {
        return this.nomeUsuario;
    }
}

