package com.odontoweb.control;

import com.odontoweb.dao.UsuarioDAO;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/LoginController")
public class LoginController extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private UsuarioDAO usuarioDao = new UsuarioDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String txtUsuario = request.getParameter("txtUsuario");
        String txtClave = request.getParameter("txtClave");

        // Llama al DAO para comprobar las credenciales en PostgreSQL
        boolean loginExitoso = usuarioDao.login(txtUsuario, txtClave);

        if (loginExitoso) {
            HttpSession session = request.getSession();
            session.setAttribute("usuarioLogueado", txtUsuario);
            response.sendRedirect("dashboard.jsp");
        } else {
            request.setAttribute("error", "Usuario o contraseña incorrectos. Intente de nuevo.");
            request.getRequestDispatcher("index.jsp").forward(request, response);
        }
    }
}