package com.odontoweb.modelo;

public class Usuario {
    private String usuario;
    private String clave;

    // Constructor vacío obligatorio
    public Usuario() {
    }

    // Constructor con parámetros
    public Usuario(String usuario, String clave) {
        this.usuario = usuario;
        this.clave = clave;
    }

    // Getters y Setters
    public String getUsuario() {
        return usuario;
    }

    public void setUsuario(String usuario) {
        this.usuario = usuario;
    }

    public String getClave() {
        return clave;
    }

    public void setClave(String clave) {
        this.clave = clave;
    }
}