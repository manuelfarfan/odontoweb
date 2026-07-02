package com.odontoweb.control;

import com.odontoweb.dao.CitaDAO;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/MarcarEnvioController")
public class MarcarEnvioController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int idCita = Integer.parseInt(request.getParameter("idCita"));
        CitaDAO dao = new CitaDAO();

        boolean ok = dao.marcarComoEnviado(idCita);

        if (ok) {
            response.getWriter().write("OK");
        } else {
            response.setStatus(500);
        }
    }
}