package com.odontoweb.control;

import com.odontoweb.dao.Conexion;
import com.odontoweb.dao.PlantillaDAO;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.net.URLEncoder;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/WhatsAppController")
public class WhatsAppController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int idCita = Integer.parseInt(request.getParameter("txtIdCita"));
        int idPlantilla = Integer.parseInt(request.getParameter("txtIdPlantilla"));

        PlantillaDAO dao = new PlantillaDAO();
        String mensajeTexto = dao.obtenerMensajeFormateado(idCita, idPlantilla);

        // Obtenemos el teléfono del paciente asignado a esa cita
        String telefono = "";
        String sqlTel = "SELECT p.telefono_whatsapp FROM cita c INNER JOIN paciente p ON c.id_paciente = p.id_paciente WHERE c.id_cita = ?";

        try (Connection conn = Conexion.getConexion();
             PreparedStatement ps = conn.prepareStatement(sqlTel)) {
            ps.setInt(1, idCita);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) telefono = rs.getString("telefono_whatsapp");
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        // Codificamos el texto para que sea seguro viajar en una URL web (ej: convierte espacios en %20)
        String textoCodificado = URLEncoder.encode(mensajeTexto, "UTF-8");
        String urlWhatsApp = "https://api.whatsapp.com/send?phone=" + telefono + "&text=" + textoCodificado;

        // Mandamos la URL final a la vista para abrirla usando JavaScript de inmediato
        request.setAttribute("urlWhatsApp", urlWhatsApp);
        request.getRequestDispatcher("whatsapp.jsp").forward(request, response);
    }
}