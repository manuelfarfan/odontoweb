package com.odontoweb.dao;

import java.sql.Connection;
import java.sql.DriverManager;

public class Conexion {
    // Centralizas tus datos AQUÍ una sola vez
    private static final String URL = "jdbc:postgresql://localhost:5432/sistema_web";
    private static final String USER = "postgres";
    private static final String PASSWORD = "12345";

    public static Connection getConexion() {
        try {
            Class.forName("org.postgresql.Driver");
            return DriverManager.getConnection(URL, USER, PASSWORD);
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }
}