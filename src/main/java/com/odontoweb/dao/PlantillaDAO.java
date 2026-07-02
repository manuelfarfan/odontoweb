package com.odontoweb.dao;

import com.odontoweb.modelo.Plantilla;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class PlantillaDAO {

    public List<Plantilla> listarPlantillas() {
        List<Plantilla> lista = new ArrayList<>();
        String sql = "SELECT * FROM plantilla_notificacion";
        try (Connection conn = Conexion.getConexion();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Plantilla p = new Plantilla();
                p.setIdPlantilla(rs.getInt("id_plantilla"));
                p.setTituloPlantilla(rs.getString("titulo_plantilla"));
                p.setCuerpoMensaje(rs.getString("cuerpo_mensaje"));
                lista.add(p);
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
    // Método clave para construir el mensaje combinando los datos de la cita y el paciente
    public String obtenerMensajeFormateado(int idCita, int idPlantilla) {
        String mensajeFinal = "";
        String sqlCita = "SELECT (p.nombres || ' ' || p.apellidos) as paciente, p.telefono_whatsapp, c.fecha_cita, c.hora_cita " +
                "FROM cita c INNER JOIN paciente p ON c.id_paciente = p.id_paciente WHERE c.id_cita = ?";
        String sqlPlantilla = "SELECT cuerpo_mensaje FROM plantilla_notificacion WHERE id_plantilla = ?";

        try (Connection conn = Conexion.getConexion();
             PreparedStatement psCita = conn.prepareStatement(sqlCita);
             PreparedStatement psPlan = conn.prepareStatement(sqlPlantilla)) {

            psCita.setInt(1, idCita);
            psPlan.setInt(1, idPlantilla);

            String cuerpo = "";
            try (ResultSet rsPlan = psPlan.executeQuery()) {
                if (rsPlan.next()) cuerpo = rsPlan.getString("cuerpo_mensaje");
            }

            try (ResultSet rsCita = psCita.executeQuery()) {
                if (rsCita.next()) {
                    String paciente = rsCita.getString("paciente");
                    String fecha = rsCita.getDate("fecha_cita").toString();
                    String hora = rsCita.getTime("hora_cita").toString().substring(0, 5);

                    // Reemplazo dinámico de etiquetas por los valores reales
                    mensajeFinal = cuerpo.replace("{paciente}", paciente)
                            .replace("{fecha}", fecha)
                            .replace("{hora}", hora);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return mensajeFinal;
    }
}