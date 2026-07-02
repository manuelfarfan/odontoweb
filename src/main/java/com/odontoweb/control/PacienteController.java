package com.odontoweb.control;

import com.odontoweb.dao.PacienteDAO;
import com.odontoweb.modelo.Paciente;
import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.Date;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/PacienteController")
public class PacienteController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Forzamos la codificación UTF-8 para evitar problemas con la Ñ o tildes en los nombres
        request.setCharacterEncoding("UTF-8");

        // 1. Capturamos los datos del formulario JSP
        String ci = request.getParameter("txtCi");
        String nombres = request.getParameter("txtNombres");
        String apellidos = request.getParameter("txtApellidos");
        String fechaNacStr = request.getParameter("txtFechaNac"); // Llega como "YYYY-MM-DD"
        String genero = request.getParameter("txtGenero");
        String whatsapp = request.getParameter("txtWhatsapp");
        String direccion = request.getParameter("txtDireccion");
        String correo = request.getParameter("txtCorreo");

        // 2. Convertimos la fecha String a un objeto java.util.Date
        Date fechaNacimiento = null;
        try {
            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
            fechaNacimiento = sdf.parse(fechaNacStr);
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error en el formato de la fecha de nacimiento.");
            request.getRequestDispatcher("pacientes.jsp").forward(request, response);
            return;
        }

        // 3. Armamos nuestro objeto Paciente
        Paciente nuevoPaciente = new Paciente();
        nuevoPaciente.setCi(ci);
        nuevoPaciente.setNombres(nombres);
        nuevoPaciente.setApellidos(apellidos);
        nuevoPaciente.setFechaNacimiento(fechaNacimiento);
        nuevoPaciente.setGenero(genero);
        nuevoPaciente.setTelefonoWhatsapp(whatsapp);
        nuevoPaciente.setDireccion(direccion);
        nuevoPaciente.setCorreo(correo);

        // 4. Enviamos el objeto al DAO para que se guarde en PostgreSQL
        PacienteDAO dao = new PacienteDAO();
        boolean insertadoOk = dao.insertar(nuevoPaciente);

        // 5. Evaluamos el resultado y devolvemos la respuesta a la pantalla
        if (insertadoOk) {
            request.setAttribute("mensaje", "¡Paciente registrado con éxito en el sistema!");
        } else {
            request.setAttribute("error", "No se pudo registrar al paciente. Revisa si el C.I. ya existe.");
        }

        // Refrescamos la misma vista para mostrar los datos actualizados en la tabla
        request.getRequestDispatcher("pacientes.jsp").forward(request, response);
    }
}