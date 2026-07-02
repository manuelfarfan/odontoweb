package com.odontoweb.control;

import com.odontoweb.dao.HistorialDAO;
import com.odontoweb.modelo.HistorialClinico;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/HistorialController")
public class HistorialController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        int idPaciente = Integer.parseInt(request.getParameter("txtIdPaciente"));

        HistorialClinico hc = new HistorialClinico();
        hc.setIdPaciente(idPaciente);
        hc.setEstadoExpediente("ABIERTO");

        HistorialDAO dao = new HistorialDAO();
        boolean ok = dao.insertar(hc);

        if (ok) {
            request.setAttribute("mensaje", "¡Historial clínico abierto con éxito!");
        } else {
            request.setAttribute("error", "El paciente seleccionado ya cuenta con un historial clínico.");
        }

        request.getRequestDispatcher("historial.jsp").forward(request, response);
    }
}