package com.odontoweb.modelo;

import java.util.Date;

public class Paciente {
    private int idPaciente;
    private String ci;
    private String nombres;
    private String apellidos;
    private Date fechaNacimiento;
    private String genero;
    private String direccion;
    private String telefonoWhatsapp;
    private String correo;

    // Constructor vacío
    public Paciente() {}

    // Constructor completo para listar
    public Paciente(int idPaciente, String ci, String nombres, String apellidos, Date fechaNacimiento, String genero, String direccion, String telefonoWhatsapp, String correo) {
        this.idPaciente = idPaciente;
        this.ci = ci;
        this.nombres = nombres;
        this.apellidos = apellidos;
        this.fechaNacimiento = fechaNacimiento;
        this.genero = genero;
        this.direccion = direccion;
        this.telefonoWhatsapp = telefonoWhatsapp;
        this.correo = correo;
    }

    // Getters y Setters
    public int getIdPaciente() { return idPaciente; }
    public void setIdPaciente(int idPaciente) { this.idPaciente = idPaciente; }

    public String getCi() { return ci; }
    public void setCi(String ci) { this.ci = ci; }

    public String getNombres() { return nombres; }
    public void setNombres(String nombres) { this.nombres = nombres; }

    public String getApellidos() { return apellidos; }
    public void setApellidos(String apellidos) { this.apellidos = apellidos; }

    public Date getFechaNacimiento() { return fechaNacimiento; }
    public void setFechaNacimiento(Date fechaNacimiento) { this.fechaNacimiento = fechaNacimiento; }

    public String getGenero() { return genero; }
    public void setGenero(String genero) { this.genero = genero; }

    public String getDireccion() { return direccion; }
    public void setDireccion(String direccion) { this.direccion = direccion; }

    public String getTelefonoWhatsapp() { return telefonoWhatsapp; }
    public void setTelefonoWhatsapp(String telefonoWhatsapp) { this.telefonoWhatsapp = telefonoWhatsapp; }

    public String getCorreo() { return correo; }
    public void setCorreo(String correo) { this.correo = correo; }
}