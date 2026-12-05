/*
    Document   : Exames.java
    Created on : 05 de dez. de 2026, 10:13:29
    Author     : Pedro Paulo 
 */

package model;

import java.util.Date;

/*
 * Model da entidade Exames (exames solicitados durante um atendimento).
 * Representa a tabela: exames
 */

public class Exames {
    // Atributos
    private int idExame;
    private int atendimentoId;
    private String tipoExame;
    private Date dataSolicitacao;
    private Date dataResultado;
    private String resultado;
    private String laboratorio;
    private String status;
    private String observacoes;
    private String profissionalSolicitante;

    // Atributo só para exibição
    private String nomePaciente;

    // Métodos Construtores
    public Exames() {
    }

    public Exames(int p_id, int p_atendimentoId, String p_tipoExame, String p_laboratorio,
                  String p_observacoes, String p_profissionalSolicitante) {
        this.idExame = p_id;
        this.atendimentoId = p_atendimentoId;
        this.tipoExame = p_tipoExame;
        this.laboratorio = p_laboratorio;
        this.observacoes = p_observacoes;
        this.profissionalSolicitante = p_profissionalSolicitante;
    }

    // Métodos Setters
    public void setIdExame(int p_id) { this.idExame = p_id; }
    public void setAtendimentoId(int p_id) { this.atendimentoId = p_id; }
    public void setTipoExame(String p_tipo) { this.tipoExame = p_tipo; }
    public void setDataSolicitacao(Date p_data) { this.dataSolicitacao = p_data; }
    public void setDataResultado(Date p_data) { this.dataResultado = p_data; }
    public void setResultado(String p_resultado) { this.resultado = p_resultado; }
    public void setLaboratorio(String p_lab) { this.laboratorio = p_lab; }
    public void setStatus(String p_status) { this.status = p_status; }
    public void setObservacoes(String p_obs) { this.observacoes = p_obs; }
    public void setProfissionalSolicitante(String p_prof) { this.profissionalSolicitante = p_prof; }
    public void setNomePaciente(String p_nome) { this.nomePaciente = p_nome; }

    // Métodos Getters
    public int getIdExame() { return this.idExame; }
    public int getAtendimentoId() { return this.atendimentoId; }
    public String getTipoExame() { return this.tipoExame; }
    public Date getDataSolicitacao() { return this.dataSolicitacao; }
    public Date getDataResultado() { return this.dataResultado; }
    public String getResultado() { return this.resultado; }
    public String getLaboratorio() { return this.laboratorio; }
    public String getStatus() { return this.status; }
    public String getObservacoes() { return this.observacoes; }
    public String getProfissionalSolicitante() { return this.profissionalSolicitante; }
    public String getNomePaciente() { return this.nomePaciente; }
}