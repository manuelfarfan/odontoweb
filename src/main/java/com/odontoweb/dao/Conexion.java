package com.odontoweb.dao;

import java.sql.Connection;
import java.sql.DriverManager;

public class Conexion {

    public static Connection getConexion() {
        try {
            Class.forName("org.postgresql.Driver");

            String url = System.getenv("DATABASE_URL");
            String user = System.getenv("DATABASE_USER");
            String password = System.getenv("DATABASE_PASSWORD");

            // Si no hay variables de entorno (trabajando en tu PC local), usa estos valores por defecto
            if (url == null) {
                url = "jdbc:postgresql://localhost:5432/sistema_web";
                user = "postgres";
                password = "12345";
            }

            return DriverManager.getConnection(url, user, password);
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }
}