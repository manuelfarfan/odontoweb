package com.odontoweb.control;

import com.odontoweb.dao.CitaDAO;
import com.odontoweb.modelo.Cita;
import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.Date;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/CitaController")
public class CitaController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        // 1. Capturamos los parámetros del formulario JSP
        int idPaciente = Integer.parseInt(request.getParameter("txtIdPaciente"));
        int idPersonal = Integer.parseInt(request.getParameter("txtIdPersonal"));
        String fechaCitaStr = request.getParameter("txtFechaCita"); // "YYYY-MM-DD"
        String horaCita = request.getParameter("txtHoraCita"); // "HH:MM"
        String motivo = request.getParameter("txtMotivo");

        // 2. Parseamos la fecha
        Date fechaCita = null;
        try {
            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
            fechaCita = sdf.parse(fechaCitaStr);
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error en el formato de la fecha de la cita.");
            request.getRequestDispatcher("citas.jsp").forward(request, response);
            return;
        }

        // 3. Construimos el objeto Cita
        Cita nuevaCita = new Cita();
        nuevaCita.setIdPaciente(idPaciente);
        nuevaCita.setIdPersonal(idPersonal);
        nuevaCita.setFechaCita(fechaCita);
        nuevaCita.setHoraCita(horaCita);
        nuevaCita.setMotivo(motivo);
        nuevaCita.setEstadoCita("PENDIENTE"); // Estado inicial por defecto

        // 4. Guardamos en la base de datos mediante el DAO
        CitaDAO dao = new CitaDAO();
        boolean insertOk = dao.insertar(nuevaCita);

        // 5. Devolvemos respuesta a la vista
        if (insertOk) {
            request.setAttribute("mensaje", "¡Cita médica programada correctamente!");
        } else {
            request.setAttribute("error", "Hubo un problema al registrar la cita en la base de datos.");
        }

        // Refrescamos la pantalla de citas
        request.getRequestDispatcher("citas.jsp").forward(request, response);
    }
}