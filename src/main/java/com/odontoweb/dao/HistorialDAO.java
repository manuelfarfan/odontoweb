package com.odontoweb.dao;

import com.odontoweb.modelo.HistorialClinico;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class HistorialDAO {

    public boolean insertar(HistorialClinico hc) {
        String sql = "INSERT INTO historial_clinico (id_paciente, estado_expediente) VALUES (?, ?)";
        try (Connection conn = Conexion.getConexion();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, hc.getIdPaciente());
            ps.setString(2, hc.getEstadoExpediente());
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public List<HistorialClinico> listar() {
        List<HistorialClinico> lista = new ArrayList<>();
        String sql = "SELECT h.*, (p.nombres || ' ' || p.apellidos) as paciente_nombre " +
                "FROM historial_clinico h " +
                "INNER JOIN paciente p ON h.id_paciente = p.id_paciente " +
                "ORDER BY h.id_historial DESC";
        try (Connection conn = Conexion.getConexion();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                HistorialClinico hc = new HistorialClinico();
                hc.setIdHistorial(rs.getInt("id_historial"));
                hc.setIdPaciente(rs.getInt("id_paciente"));
                hc.setFechaApertura(rs.getDate("fecha_apertura"));
                hc.setEstadoExpediente(rs.getString("estado_expediente"));
                hc.setNombrePaciente(rs.getString("paciente_nombre"));
                lista.add(hc);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return lista;
    }
}