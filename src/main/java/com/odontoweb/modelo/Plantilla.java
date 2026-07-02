package com.odontoweb.modelo;

public class Plantilla {
    private int idPlantilla;
    private String tituloPlantilla;
    private String cuerpoMensaje;

    public Plantilla() {}

    public int getIdPlantilla() { return idPlantilla; }
    public void setIdPlantilla(int idPlantilla) { this.idPlantilla = idPlantilla; }

    public String getTituloPlantilla() { return tituloPlantilla; }
    public void setTituloPlantilla(String tituloPlantilla) { this.tituloPlantilla = tituloPlantilla; }

    public String getCuerpoMensaje() { return cuerpoMensaje; }
    public void setCuerpoMensaje(String cuerpoMensaje) { this.cuerpoMensaje = cuerpoMensaje; }
}