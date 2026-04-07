package com.mycompany.consultorio.controllers;

import com.company.consultorio.dao.UsuarioDao;
import com.company.consultorio.validacion.LoginUtil;
import com.company.consultorio.validacion.ValidacionException;
import com.mycompany.consultorio.model.Usuario;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet("/login-usuario")
public class LoginControllers extends HttpServlet {

    private UsuarioDao usuarioDao;

    @Override
    public void init() throws ServletException {
        super.init();
        this.usuarioDao = new UsuarioDao();

    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {

            Usuario user = LoginUtil.autenticarUsuario(request, usuarioDao);

            HttpSession session = request.getSession();
            session.setAttribute("user", user);
            if ("ADMIN".equals(user.getRol())) {
                response.sendRedirect("dashboard-admin");
            } else {
                response.sendRedirect("consultorio");
            }
        } catch (ValidacionException e) {

            List<String> errores = e.getErrores();

            request.setAttribute("listaErrores", errores);
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
    }
}
