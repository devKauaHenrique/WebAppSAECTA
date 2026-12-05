/*
    Document   : Consultas.java
    Created on : 04 de dez. de 2026, 22:48:20
    Author     : Abner Ferreira
 */

package model;
import java.util.Date;

/*
 * Model da entidade Consultas (consulta realizada durante um atendimento).
 * Representa a tabela: consultas
 */

public class Consultas {
    
    // Atributos (colunas da tabela)
    private int idConsulta;
    private int atendimentoId;
    private String sintomas;
    private String diagnostico;
    private String encaminhamento;
    private String medicamentos;
    private String observacoes;
    private Date retorno;
    private String profissional;
    private Date dataConsulta;

    // Atributos só para EXIBIÇÃO (vêm do JOIN, não existem na tabela)
    private String nomePaciente;
    private String tipoAtendimento;
    private String statusAtendimento;
    
    // Métodos Construtores
    public Consultas() {
    }
    
    public Consultas(int p_id, int p_atendimentoId, String p_sintomas, String p_diagnostico,
                     String p_encaminhamento, String p_medicamentos, String p_observacoes,
                     Date p_retorno, String p_profissional) {
        this.idConsulta = p_id;
        this.atendimentoId = p_atendimentoId;
        this.sintomas = p_sintomas;
        this.diagnostico = p_diagnostico;
        this.encaminhamento = p_encaminhamento;
        this.medicamentos = p_medicamentos;
        this.observacoes = p_observacoes;
        this.retorno = p_retorno;
        this.profissional = p_profissional;
    }
    
    // Métodos Setters
    public void setIdConsulta(int p_id) { this.idConsulta = p_id; }
    public void setAtendimentoId(int p_id) { this.atendimentoId = p_id; }
    public void setSintomas(String p_sintomas) { this.sintomas = p_sintomas; }
    public void setDiagnostico(String p_diagnostico) { this.diagnostico = p_diagnostico; }
    public void setEncaminhamento(String p_enc) { this.encaminhamento = p_enc; }
    public void setMedicamentos(String p_med) { this.medicamentos = p_med; }
    public void setObservacoes(String p_obs) { this.observacoes = p_obs; }
    public void setRetorno(Date p_retorno) { this.retorno = p_retorno; }
    public void setProfissional(String p_prof) { this.profissional = p_prof; }
    public void setDataConsulta(Date p_data) { this.dataConsulta = p_data; }
    public void setNomePaciente(String p_nome) { this.nomePaciente = p_nome; }
    public void setTipoAtendimento(String p_tipo) { this.tipoAtendimento = p_tipo; }
    public void setStatusAtendimento(String p_status) { this.statusAtendimento = p_status; }
    
    // Métodos Getters
    public int getIdConsulta() { return this.idConsulta; }
    public int getAtendimentoId() { return this.atendimentoId; }
    public String getSintomas() { return this.sintomas; }
    public String getDiagnostico() { return this.diagnostico; }
    public String getEncaminhamento() { return this.encaminhamento; }
    public String getMedicamentos() { return this.medicamentos; }
    public String getObservacoes() { return this.observacoes; }
    public Date getRetorno() { return this.retorno; }
    public String getProfissional() { return this.profissional; }
    public Date getDataConsulta() { return this.dataConsulta; }
    public String getNomePaciente() { return this.nomePaciente; }
    public String getTipoAtendimento() { return this.tipoAtendimento; }
    public String getStatusAtendimento() { return this.statusAtendimento; }
}
