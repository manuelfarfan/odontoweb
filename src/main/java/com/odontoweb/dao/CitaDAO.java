package com.odontoweb.dao;

import com.odontoweb.modelo.Cita;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class CitaDAO {

    // Método para registrar una nueva cita
    public boolean insertar(Cita cita) {
        String sql = "INSERT INTO cita (id_paciente, id_personal, fecha_cita, hora_cita, motivo, estado_cita) VALUES (?, ?, ?, cast(? as TIME), ?, ?)";

        try (Connection conn = Conexion.getConexion();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, cita.getIdPaciente());
            ps.setInt(2, cita.getIdPersonal());
            ps.setDate(3, new java.sql.Date(cita.getFechaCita().getTime()));
            ps.setString(4, cita.getHoraCita()); // El cast(? as TIME) se encarga de convertirlo en Postgres
            ps.setString(5, cita.getMotivo());
            ps.setString(6, cita.getEstadoCita());

            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    // Método para listar todas las citas con los nombres de Paciente y Personal
    public List<Cita> listar() {
        List<Cita> lista = new ArrayList<>();
        // Hacemos INNER JOIN para traer los nombres reales en vez de solo los códigos ID
        String sql = "SELECT c.*, (p.nombres || ' ' || p.apellidos) as paciente_nombre, per.nombres as personal_nombre " +
                "FROM cita c " +
                "INNER JOIN paciente p ON c.id_paciente = p.id_paciente " +
                "INNER JOIN personal per ON c.id_personal = per.id_personal " +
                "ORDER BY c.fecha_cita ASC, c.hora_cita ASC";

        try (Connection conn = Conexion.getConexion();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Cita c = new Cita();
                c.setIdCita(rs.getInt("id_cita"));
                c.setIdPaciente(rs.getInt("id_paciente"));
                c.setIdPersonal(rs.getInt("id_personal"));
                c.setFechaCita(rs.getDate("fecha_cita"));
                c.setHoraCita(rs.getString("hora_cita"));
                c.setMotivo(rs.getString("motivo"));
                c.setEstadoCita(rs.getString("estado_cita"));

                // Mapeamos los nombres calculados en el query
                c.setNombrePaciente(rs.getString("paciente_nombre"));
                c.setNombrePersonal(rs.getString("personal_nombre"));

                lista.add(c);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return lista;
    }
    public boolean marcarComoEnviado(int idCita) {
        String sql = "UPDATE cita SET estado_notificacion = 'ENVIADO' WHERE id_cita = ?";
        try (Connection conn = Conexion.getConexion();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, idCita);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
}