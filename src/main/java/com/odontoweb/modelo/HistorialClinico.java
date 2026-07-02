package com.odontoweb.modelo;

import java.util.Date;

public class HistorialClinico {
    private int idHistorial;
    private int idPaciente;
    private Date fechaApertura;
    private String estadoExpediente;

    // Auxiliar para el JOIN
    private String nombrePaciente;

    public HistorialClinico() {}

    public int getIdHistorial() { return idHistorial; }
    public void setIdHistorial(int idHistorial) { this.idHistorial = idHistorial; }

    public int getIdPaciente() { return idPaciente; }
    public void setIdPaciente(int idPaciente) { this.idPaciente = idPaciente; }

    public Date getFechaApertura() { return fechaApertura; }
    public void setFechaApertura(Date fechaApertura) { this.fechaApertura = fechaApertura; }

    public String getEstadoExpediente() { return estadoExpediente; }
    public void setEstadoExpediente(String estadoExpediente) { this.estadoExpediente = estadoExpediente; }

    public String getNombrePaciente() { return nombrePaciente; }
    public void setNombrePaciente(String nombrePaciente) { this.nombrePaciente = nombrePaciente; }
}